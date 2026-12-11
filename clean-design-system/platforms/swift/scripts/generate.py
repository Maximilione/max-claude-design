#!/usr/bin/env python3
"""Genera Sources/CleanDesignSystem/Tokens.swift da ../../tokens.json e ../../tokens.css.

Uso (dalla cartella platforms/swift):
    python3 scripts/generate.py

Scrive anche figma-ios-code-syntax.json: la code syntax iOS da impostare
su ogni variabile Figma (per esempio "text/high_em" -> "CDSColor.textHighEm").
Non modificare Tokens.swift a mano: rigeneralo.
"""
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
PKG = HERE.parent
ROOT = PKG.parent.parent
TOKENS_JSON = ROOT / "tokens.json"
if not TOKENS_JSON.exists():
    TOKENS_JSON = ROOT / "reference" / "tokens.json"
TOKENS_CSS = ROOT / "tokens.css"
OUT_SWIFT = PKG / "Sources" / "CleanDesignSystem" / "Tokens.swift"
OUT_FIGMA = PKG / "figma-ios-code-syntax.json"

THEMES = ["light", "dark", "graphite", "midnight"]
THEME_SCHEME = {"light": ".light", "dark": ".dark", "graphite": ".light", "midnight": ".dark"}

RADIUS_NAMES = {
    "radius/none": "none", "radius/xs": "xs", "radius/sm": "sm", "radius/md": "md",
    "radius/lg": "lg", "radius/xl": "xl", "radius/2xl": "xxl", "radius/20": "r20",
    "radius/32": "r32", "radius/full": "full",
}

# Stile Figma -> (nome Swift, classe CSS, Font.TextStyle per Dynamic Type)
TEXT_STYLES = {
    "Display/Hero": ("hero", "t-hero", "largeTitle"),
    "Title/Large": ("titleLarge", "t-title-lg", "largeTitle"),
    "Title/1": ("title1", "t-title-1", "title"),
    "Title/2": ("title2", "t-title-2", "title2"),
    "Title/3": ("title3", "t-title-3", "title3"),
    "Text/Headline": ("headline", "t-headline", "headline"),
    "Text/Body": ("body", "t-body", "body"),
    "Text/Callout": ("callout", "t-callout", "callout"),
    "Text/Subhead": ("subhead", "t-subhead", "subheadline"),
    "Text/Subhead Emphasized": ("subheadEmphasized", "t-subhead-e", "subheadline"),
    "Text/Footnote": ("footnote", "t-footnote", "footnote"),
    "Text/Footnote Emphasized": ("footnoteEmphasized", "t-footnote-e", "footnote"),
    "Text/Caption": ("caption", "t-caption", "caption"),
    "Mono/Numeric": ("numeric", "t-numeric", "subheadline"),
}


def camel(figma_name: str) -> str:
    """'surface/special/l1-d0' -> 'surfaceSpecialL1D0'."""
    parts = [p for p in re.split(r"[/_\-\s]+", figma_name) if p]
    out = parts[0].lower()
    for p in parts[1:]:
        out += p[0].upper() + p[1:]
    return out


def parse_color(value: str):
    """Ritorna (hex int, alpha float)."""
    v = value.strip()
    m = re.fullmatch(r"#([0-9a-fA-F]{6})", v)
    if m:
        return int(m.group(1), 16), 1.0
    m = re.fullmatch(r"#([0-9a-fA-F]{8})", v)
    if m:
        n = int(m.group(1), 16)
        return n >> 8, round((n & 0xFF) / 255, 4)
    m = re.fullmatch(r"rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*([0-9.]+)\s*)?\)", v)
    if m:
        r, g, b = (int(m.group(i)) for i in (1, 2, 3))
        a = float(m.group(4)) if m.group(4) is not None else 1.0
        return (r << 16) | (g << 8) | b, a
    raise ValueError(f"Colore non riconosciuto: {value}")


def fmt_num(x: float) -> str:
    s = f"{x:.4f}".rstrip("0").rstrip(".")
    return s if "." in s else s + ".0"


def parse_shadow_list(css_value: str):
    layers = []
    for part in re.split(r",\s*(?![^()]*\))", css_value.strip()):
        m = re.fullmatch(
            r"(-?[0-9.]+)(?:px)?\s+(-?[0-9.]+)(?:px)?\s+(-?[0-9.]+)(?:px)?(?:\s+(-?[0-9.]+)(?:px)?)?\s+(rgba?\([^)]*\))",
            part.strip(),
        )
        if not m:
            raise ValueError(f"Ombra non riconosciuta: {part}")
        x, y, blur = float(m.group(1)), float(m.group(2)), float(m.group(3))
        spread = float(m.group(4)) if m.group(4) else 0.0
        rgb, a = parse_color(m.group(5).replace(" ", ""))
        layers.append((x, y, blur, spread, rgb, a))
    return layers


def parse_css(css: str):
    root = re.search(r":root\s*\{(.*?)\n\}", css, re.S).group(1)
    elev = {int(n): parse_shadow_list(v) for n, v in re.findall(r"--elevation-(\d):\s*([^;]+);", root)}
    dark_line = next(
        body for sel, body in re.findall(r"([^{}]*)\{([^{}]*)\}", css)
        if '[data-theme="dark"]' in sel and "--elevation-" in body
    )
    elev_dark = {int(n): parse_shadow_list(v) for n, v in re.findall(r"--elevation-(\d):\s*([^;]+);", dark_line)}
    eases = {k: [float(x) for x in v.split(",")] for k, v in re.findall(r"--(ease(?:-out)?):\s*cubic-bezier\(([^)]*)\);", root)}
    durs = {k: int(v) for k, v in re.findall(r"--dur-(\w+):\s*(\d+)ms;", root)}
    blur = re.search(r"--glass-blur:\s*blur\((\d+)px\)\s*saturate\((\d+)%\)", root)
    tracking = {}
    for cls, body in re.findall(r"\.(t-[\w-]+)\s*\{([^}]*)\}", css):
        m = re.search(r"letter-spacing:\s*(-?[0-9.]+)em", body)
        tracking[cls] = float(m.group(1)) if m else 0.0
    return elev, elev_dark, eases, durs, (int(blur.group(1)), int(blur.group(2))), tracking


def main():
    data = json.loads(TOKENS_JSON.read_text())
    css = TOKENS_CSS.read_text()
    themes = data["themes"]
    names = list(themes["light"].keys())
    for t in THEMES:
        missing = set(names) ^ set(themes[t].keys())
        if missing:
            sys.exit(f"Tema {t}: variabili non allineate {sorted(missing)}")
    swift_names = [camel(n) for n in names]
    if len(set(swift_names)) != len(swift_names):
        sys.exit("Collisione di nomi Swift")
    order = sorted(range(len(names)), key=lambda i: names[i])
    names = [names[i] for i in order]
    swift_names = [swift_names[i] for i in order]

    elev, elev_dark, eases, durs, glass, tracking = parse_css(css)

    L = []
    w = L.append
    w("// Clean Design System: token per Swift e SwiftUI.")
    w("// FILE GENERATO da scripts/generate.py a partire da tokens.json e tokens.css.")
    w("// Non modificarlo a mano: cambia i token e rilancia `python3 scripts/generate.py`.")
    w(f"// Fonte: {data.get('figma', '')} (versione token {data.get('version', '')}).")
    w("")
    w("import SwiftUI")
    w("")
    w("// MARK: - Colore grezzo")
    w("")
    w("/// Colore sRGB grezzo, indipendente da SwiftUI, UIKit e AppKit.")
    w("public struct CDSRGBA: Hashable, Sendable {")
    w("    public let red: Double")
    w("    public let green: Double")
    w("    public let blue: Double")
    w("    public let alpha: Double")
    w("")
    w("    public init(red: Double, green: Double, blue: Double, alpha: Double = 1) {")
    w("        self.red = red")
    w("        self.green = green")
    w("        self.blue = blue")
    w("        self.alpha = alpha")
    w("    }")
    w("")
    w("    /// `CDSRGBA(hex: 0x1D1D1F)` oppure `CDSRGBA(hex: 0xFFFFFF, alpha: 0.72)`.")
    w("    public init(hex: UInt32, alpha: Double = 1) {")
    w("        self.red = Double((hex >> 16) & 0xFF) / 255")
    w("        self.green = Double((hex >> 8) & 0xFF) / 255")
    w("        self.blue = Double(hex & 0xFF) / 255")
    w("        self.alpha = alpha")
    w("    }")
    w("")
    w("    /// Colore SwiftUI statico (non cambia con il tema).")
    w("    public var color: Color {")
    w("        Color(.sRGB, red: red, green: green, blue: blue, opacity: alpha)")
    w("    }")
    w("}")
    w("")

    # Raw palette
    w("// MARK: - Palette grezza (valori esatti dei quattro temi)")
    w("")
    w("/// Valori grezzi di un tema. Una proprietà per ogni variabile della collezione Figma \"Color\".")
    w("public struct CDSRawPalette: Hashable, Sendable {")
    for n, s in zip(names, swift_names):
        w(f"    /// Figma `{n}`")
        w(f"    public var {s}: CDSRGBA")
    w("")
    w("    public init(")
    for i, s in enumerate(swift_names):
        comma = "," if i < len(swift_names) - 1 else ""
        w(f"        {s}: CDSRGBA{comma}")
    w("    ) {")
    for s in swift_names:
        w(f"        self.{s} = {s}")
    w("    }")
    w("}")
    w("")
    w("public extension CDSRawPalette {")
    for t in THEMES:
        w(f"    /// Tema {t}.")
        w(f"    static let {t} = CDSRawPalette(")
        for i, (n, s) in enumerate(zip(names, swift_names)):
            hx, a = parse_color(themes[t][n]["value"])
            comma = "," if i < len(names) - 1 else ""
            alpha = "" if a == 1.0 else f", alpha: {fmt_num(a)}"
            w(f"        {s}: CDSRGBA(hex: 0x{hx:06X}{alpha}){comma} // {themes[t][n]['value']}")
        w("    )")
        if t != THEMES[-1]:
            w("")
    w("}")
    w("")

    # Palette of SwiftUI colors
    w("// MARK: - Palette SwiftUI")
    w("")
    w("/// Tutti i colori di un tema come `Color` SwiftUI.")
    w("/// Leggila nei componenti con `@Environment(\\.cdsPalette)`: così graphite e midnight funzionano.")
    w("public struct CDSPalette {")
    w("    /// Schema colore forzato dal tema. `nil` significa: segue il sistema (light o dark).")
    w("    public let colorScheme: ColorScheme?")
    for n, s in zip(names, swift_names):
        w(f"    /// Figma `{n}`")
        w(f"    public let {s}: Color")
    w("")
    w("    /// Palette statica da un tema grezzo.")
    w("    public init(_ raw: CDSRawPalette, colorScheme: ColorScheme?) {")
    w("        self.colorScheme = colorScheme")
    for s in swift_names:
        w(f"        self.{s} = raw.{s}.color")
    w("    }")
    w("")
    w("    /// Palette dinamica: ogni colore si risolve in base all'aspetto del sistema.")
    w("    public init(light: CDSRawPalette, dark: CDSRawPalette) {")
    w("        self.colorScheme = nil")
    for s in swift_names:
        w(f"        self.{s} = Color.cdsDynamic(light: light.{s}, dark: dark.{s})")
    w("    }")
    w("}")
    w("")
    w("public extension CDSPalette {")
    w("    /// Segue il sistema: light in chiaro, dark in scuro.")
    w("    static let system = CDSPalette(light: .light, dark: .dark)")
    for t in THEMES:
        w(f"    static let {t} = CDSPalette(CDSRawPalette.{t}, colorScheme: {THEME_SCHEME[t]})")
    w("}")
    w("")

    # CDSColor
    w("// MARK: - CDSColor (code syntax iOS delle variabili Figma)")
    w("")
    w("/// Colori dinamici light/dark del sistema. Esempio: `CDSColor.textHighEm`.")
    w("/// Per graphite e midnight usa `@Environment(\\.cdsPalette)`.")
    w("public enum CDSColor {")
    for n, s in zip(names, swift_names):
        lv, dv = themes["light"][n]["value"], themes["dark"][n]["value"]
        w(f"    /// Figma `{n}`. Light {lv}, dark {dv}.")
        w(f"    public static var {s}: Color {{ CDSPalette.system.{s} }}")
    w("}")
    w("")

    # Spacing
    w("// MARK: - Spazi, raggi, controlli")
    w("")
    w("/// Scala degli spazi (collezione Figma Dimension, `space/*`).")
    w("public enum CDSSpacing {")
    for k, v in data["space"].items():
        w(f"    /// Figma `{k}`")
        w(f"    public static let {camel(k)}: CGFloat = {v}")
    w("}")
    w("")
    w("/// Scala dei raggi (`radius/*`). Usa sempre angoli continui: vedi `Shapes.swift`.")
    w("public enum CDSRadius {")
    for k, v in data["radius"].items():
        w(f"    /// Figma `{k}`")
        w(f"    public static let {RADIUS_NAMES[k]}: CGFloat = {v}")
    w("")
    w("    /// Valori finiti della scala in ordine crescente, usati per arrotondare per difetto.")
    scale = sorted(v for k, v in data["radius"].items() if k != "radius/full")
    w(f"    public static let scale: [CGFloat] = [{', '.join(str(v) for v in scale)}]")
    w("")
    w(f"    /// Corner smoothing di Figma ({data.get('cornerSmoothing', 0.6)}). In SwiftUI equivale a `RoundedCornerStyle.continuous`.")
    w(f"    public static let cornerSmoothing: Double = {data.get('cornerSmoothing', 0.6)}")
    w("}")
    w("")
    w("/// Altezze dei controlli (`control/*`).")
    w("public enum CDSControl {")
    for k, v in data["control"].items():
        w(f"    /// Figma `{k}`")
        w(f"    public static let {k.split('/')[-1]}: CGFloat = {v}")
    w("}")
    w("")

    # Elevation
    w("// MARK: - Elevazione")
    w("")
    w("/// Un livello di ombra CSS: x, y, blur, spread, colore.")
    w("public struct CDSShadowLayer: Hashable, Sendable {")
    w("    public let x: CGFloat")
    w("    public let y: CGFloat")
    w("    public let blur: CGFloat")
    w("    public let spread: CGFloat")
    w("    public let color: CDSRGBA")
    w("}")
    w("")
    w("public enum CDSElevationTokens {")

    def emit_layers(layers):
        items = []
        for x, y, b, sp, rgb, a in layers:
            items.append(
                f"CDSShadowLayer(x: {fmt_num(x)}, y: {fmt_num(y)}, blur: {fmt_num(b)}, spread: {fmt_num(sp)}, "
                f"color: CDSRGBA(hex: 0x{rgb:06X}, alpha: {fmt_num(a)}))"
            )
        return "[" + ", ".join(items) + "]"

    w("    /// `--elevation-1` ... `--elevation-6` del tema chiaro.")
    w("    public static let light: [Int: [CDSShadowLayer]] = [")
    for n in sorted(elev):
        w(f"        {n}: {emit_layers(elev[n])},")
    w("    ]")
    w("    /// Sostituzioni nei temi scuri (dark, midnight). Spread senza blur = anello sottile.")
    w("    public static let darkOverrides: [Int: [CDSShadowLayer]] = [")
    for n in sorted(elev_dark):
        w(f"        {n}: {emit_layers(elev_dark[n])},")
    w("    ]")
    w(f"    /// `--glass-blur`: blur {glass[0]} px, saturazione {glass[1]}%.")
    w(f"    public static let glassBlur: CGFloat = {glass[0]}")
    w(f"    public static let glassSaturation: Double = {fmt_num(glass[1] / 100)}")
    w("}")
    w("")

    # Motion
    w("// MARK: - Movimento")
    w("")
    w("public enum CDSMotionTokens {")
    for k, pts in eases.items():
        w(f"    /// `--{k}`: cubic-bezier({', '.join(fmt_num(p) for p in pts)})")
        w(f"    public static let {camel(k)}: (Double, Double, Double, Double) = ({', '.join(fmt_num(p) for p in pts)})")
    for k, ms in durs.items():
        w(f"    /// `--dur-{k}`: {ms} ms")
        w(f"    public static let duration{k[0].upper() + k[1:]}: Double = {fmt_num(ms / 1000)}")
    w("}")
    w("")

    # Typography
    w("// MARK: - Tipografia")
    w("")
    w("/// Specifica di uno stile di testo Figma.")
    w("public struct CDSTextSpec: Hashable {")
    w("    public let size: CGFloat")
    w("    public let lineHeight: CGFloat")
    w("    /// Peso CSS: 400, 500, 600, 700.")
    w("    public let weight: Int")
    w("    /// Letter spacing in em (frazione della dimensione).")
    w("    public let tracking: CGFloat")
    w("    public let isMono: Bool")
    w("    public let relativeTo: Font.TextStyle")
    w("")
    w("    /// Tracking in punti, per `.tracking(_:)`.")
    w("    public var trackingPoints: CGFloat { tracking * size }")
    w("}")
    w("")
    w("/// Stili di testo, stessi nomi della collezione Figma Typography.")
    w("public enum CDSTextStyle: String, CaseIterable, Sendable {")
    for fig, (sw, cls, rel) in TEXT_STYLES.items():
        w(f"    /// Figma `{fig}`, CSS `.{cls}`")
        w(f"    case {sw}")
    w("")
    w("    public var spec: CDSTextSpec {")
    w("        switch self {")
    for fig, (sw, cls, rel) in TEXT_STYLES.items():
        size, lh, weight = data["textStyles"][fig]
        mono = fig.startswith("Mono/")
        w(
            f"        case .{sw}: return CDSTextSpec(size: {size}, lineHeight: {lh}, weight: {weight}, "
            f"tracking: {fmt_num(tracking.get(cls, 0.0))}, isMono: {'true' if mono else 'false'}, relativeTo: .{rel})"
        )
    w("        }")
    w("    }")
    w("}")
    w("")
    w("/// Famiglie dei font (`font/*`).")
    w("public enum CDSFontFamily {")
    for k, v in data["font"].items():
        w(f"    public static let {k} = \"{v}\"")
    w("}")

    src = "\n".join(L) + "\n"
    if "\u2014" in src:
        sys.exit("Trovato un em dash nel sorgente generato")
    OUT_SWIFT.write_text(src)

    figma = {"colors": {}, "space": {}, "radius": {}, "control": {}}
    for n, s in zip(names, swift_names):
        figma["colors"][n] = f"CDSColor.{s}"
    for k in data["space"]:
        figma["space"][k] = f"CDSSpacing.{camel(k)}"
    for k in data["radius"]:
        figma["radius"][k] = f"CDSRadius.{RADIUS_NAMES[k]}"
    for k in data["control"]:
        figma["control"][k] = f"CDSControl.{k.split('/')[-1]}"
    OUT_FIGMA.write_text(json.dumps(figma, indent=2, ensure_ascii=False) + "\n")
    print(f"Scritto {OUT_SWIFT.relative_to(PKG)} ({len(swift_names)} colori x {len(THEMES)} temi)")
    print(f"Scritto {OUT_FIGMA.relative_to(PKG)}")


if __name__ == "__main__":
    main()
