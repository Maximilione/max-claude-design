#!/usr/bin/env python3
"""Genera cds/src/main/kotlin/dev/max/cds/Tokens.kt da tokens.json (e tokens.css).

Uso (dalla cartella platforms/kotlin):
    python3 scripts/generate.py [percorso/tokens.json] [percorso/tokens.css]

Default: ../../tokens.json e ../../tokens.css rispetto a platforms/kotlin.

Regola dei nomi (uguale alla code syntax Android delle variabili Figma):
il nome Figma si divide su "/", "_" e "-" e diventa lowerCamelCase.
    text/high_em          -> textHighEm
    surface/special/l1-d0 -> surfaceSpecialL1D0
    accent/high_em_hover  -> accentHighEmHover
    chart/1               -> chart1
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]  # platforms/kotlin
DEFAULT_JSON = (ROOT / "../../tokens.json").resolve()
if not DEFAULT_JSON.exists():
    DEFAULT_JSON = (ROOT / "../../reference/tokens.json").resolve()
DEFAULT_CSS = (ROOT / "../../tokens.css").resolve()
OUT = ROOT / "cds/src/main/kotlin/dev/max/cds/Tokens.kt"

THEMES = [("light", "Light"), ("dark", "Dark"), ("graphite", "Graphite"), ("midnight", "Midnight")]

RADIUS_NAMES = {
    "radius/none": "none",
    "radius/xs": "xs",
    "radius/sm": "sm",
    "radius/md": "md",
    "radius/lg": "lg",
    "radius/xl": "xl",
    "radius/2xl": "xxl",
    "radius/20": "r20",
    "radius/32": "r32",
    "radius/full": "full",
}

TEXT_STYLE_NAMES = {
    "Display/Hero": ("hero", "t-hero"),
    "Title/Large": ("titleLarge", "t-title-lg"),
    "Title/1": ("title1", "t-title-1"),
    "Title/2": ("title2", "t-title-2"),
    "Title/3": ("title3", "t-title-3"),
    "Text/Headline": ("headline", "t-headline"),
    "Text/Body": ("body", "t-body"),
    "Text/Callout": ("callout", "t-callout"),
    "Text/Subhead": ("subhead", "t-subhead"),
    "Text/Subhead Emphasized": ("subheadEmphasized", "t-subhead-e"),
    "Text/Footnote": ("footnote", "t-footnote"),
    "Text/Footnote Emphasized": ("footnoteEmphasized", "t-footnote-e"),
    "Text/Caption": ("caption", "t-caption"),
    "Mono/Numeric": ("numeric", "t-numeric"),
}


def camel(name: str) -> str:
    parts = [p for p in re.split(r"[/_\-\s]+", name) if p]
    if not parts:
        raise ValueError(f"nome vuoto: {name!r}")
    head = parts[0][0].lower() + parts[0][1:]
    return head + "".join(p[0].upper() + p[1:] for p in parts[1:])


def kotlin_color(value: str) -> str:
    v = value.strip()
    m = re.fullmatch(r"#([0-9a-fA-F]{6})", v)
    if m:
        return f"Color(0xFF{m.group(1).upper()})"
    m = re.fullmatch(r"#([0-9a-fA-F]{8})", v)  # #RRGGBBAA (CSS)
    if m:
        h = m.group(1).upper()
        return f"Color(0x{h[6:8]}{h[0:6]})"
    m = re.fullmatch(
        r"rgba?\(\s*(\d{1,3})\s*,\s*(\d{1,3})\s*,\s*(\d{1,3})\s*(?:,\s*([0-9]*\.?[0-9]+)\s*)?\)", v
    )
    if m:
        r, g, b = (int(m.group(i)) for i in (1, 2, 3))
        for c in (r, g, b):
            if c > 255:
                raise ValueError(f"canale fuori range in {value!r}")
        rgb = f"{r:02X}{g:02X}{b:02X}"
        if m.group(4) is None or float(m.group(4)) == 1.0:
            return f"Color(0xFF{rgb})"
        a = float(m.group(4))
        # alpha float esatto (0.72 non e rappresentabile esatto in 8 bit)
        return f"Color(0xFF{rgb}).copy(alpha = {a:g}f)"
    raise ValueError(f"colore non riconosciuto: {value!r}")


def dp(n) -> str:
    return f"{n:g}.dp" if float(n) != int(n) else f"{int(n)}.dp"


def parse_letter_spacing(css_path: Path) -> dict:
    """Legge le classi .t-* di tokens.css: {classe: (peso, size, lineHeight, em)}."""
    out = {}
    if not css_path.exists():
        return out
    css = css_path.read_text(encoding="utf-8")
    for m in re.finditer(r"\.(t-[\w-]+)\s*\{([^}]*)\}", css):
        body = m.group(2)
        f = re.search(r"font:\s*(\d+)\s+(\d+)px/(\d+)px", body)
        ls = re.search(r"letter-spacing:\s*(-?[0-9]*\.?[0-9]+)em", body)
        if f:
            out[m.group(1)] = (int(f.group(1)), int(f.group(2)), int(f.group(3)), float(ls.group(1)) if ls else 0.0)
    return out


def main() -> None:
    src = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else DEFAULT_JSON
    css = Path(sys.argv[2]).resolve() if len(sys.argv) > 2 else DEFAULT_CSS
    data = json.loads(src.read_text(encoding="utf-8"))
    themes = data["themes"]

    keys = list(themes["light"].keys())
    for t, _ in THEMES:
        missing = set(keys) ^ set(themes[t].keys())
        if missing:
            raise SystemExit(f"il tema {t} ha chiavi diverse da light: {sorted(missing)}")
    props = [(k, camel(k)) for k in keys]
    names = [p for _, p in props]
    if len(set(names)) != len(names):
        raise SystemExit("collisione di nomi camelCase")

    L = []
    w = L.append
    w("// GENERATO da scripts/generate.py a partire da tokens.json. Non modificare a mano.")
    w(f"// Fonte: {data.get('name', 'Clean Design System')} v{data.get('version', '?')}, {data.get('figma', '')}")
    w("// Nomi: variabile Figma in lowerCamelCase (text/high_em -> textHighEm), uguali alla code syntax Android.")
    w("@file:Suppress(\"MagicNumber\")")
    w("")
    w("package dev.max.cds")
    w("")
    w("import androidx.compose.runtime.Immutable")
    w("import androidx.compose.ui.graphics.Color")
    w("import androidx.compose.ui.unit.Dp")
    w("import androidx.compose.ui.unit.dp")
    w("")
    w("/** Colori semantici del tema. Accesso: `CdsTheme.colors.textHighEm`. */")
    w("@Immutable")
    w("data class CdsColors(")
    for k, p in props:
        w(f"    /** Figma `{k}`, CSS `{themes['light'][k]['css']}` */")
        w(f"    val {p}: Color,")
    w(")")
    w("")
    for t, T in THEMES:
        w(f"/** Tema {t}. */")
        w(f"val {T}CdsColors: CdsColors = CdsColors(")
        for k, p in props:
            w(f"    {p} = {kotlin_color(themes[t][k]['value'])}, // {themes[t][k]['value']}")
        w(")")
        w("")

    # Spacing
    space = data["space"]
    w("/** Scala degli spazi. Accesso: `CdsTheme.spacing.space16`. */")
    w("@Immutable")
    w("data class CdsSpacing(")
    for k, v in space.items():
        w(f"    val {camel(k)}: Dp = {dp(v)},")
    w(")")
    w("")

    # Radius
    radius = data["radius"]
    w("/** Scala dei raggi. 20 e 32 solo come risultato di un calcolo concentrico. Accesso: `CdsTheme.radius.xl`. */")
    w("@Immutable")
    w("data class CdsRadius(")
    for k, v in radius.items():
        if k not in RADIUS_NAMES:
            raise SystemExit(f"raggio senza nome Kotlin: {k}")
        w(f"    /** Figma `{k}` */")
        w(f"    val {RADIUS_NAMES[k]}: Dp = {dp(v)},")
    w(") {")
    w("    /** Valori della scala in ordine crescente, senza `full`. Usati per lo snap di [concentricRadius]. */")
    scale = sorted({v for k, v in radius.items() if k != "radius/full"})
    w("    val scale: List<Dp> get() = listOf(" + ", ".join(dp(v) for v in scale) + ")")
    w("}")
    w("")

    # Control
    control = data["control"]
    w("/** Altezze dei controlli: 28 compatto, 36 standard, 44 touch e campi. */")
    w("@Immutable")
    w("data class CdsControl(")
    for k, v in control.items():
        w(f"    val {camel(k.split('/', 1)[1])}: Dp = {dp(v)},")
    w(")")
    w("")

    # Text styles specs
    ls = parse_letter_spacing(css)
    w("/** Specifica di uno stile di testo: dimensione e interlinea in sp, peso, tracking in em. */")
    w("@Immutable")
    w("data class CdsTextSpec(val size: Float, val lineHeight: Float, val weight: Int, val letterSpacingEm: Float, val mono: Boolean = false)")
    w("")
    w("/** Stili di testo da tokens.json (textStyles) e tracking dalle classi .t-* di tokens.css. */")
    w("object CdsTextSpecs {")
    for k, (p, cls) in TEXT_STYLE_NAMES.items():
        if k not in data["textStyles"]:
            raise SystemExit(f"stile mancante in tokens.json: {k}")
        size, lh, weight = data["textStyles"][k]
        em = 0.0
        if cls in ls:
            cw, cs, cl, em = ls[cls]
            if (cw, cs, cl) != (weight, size, lh):
                print(f"attenzione: {k} json={size}/{lh}/{weight} css={cs}/{cl}/{cw}", file=sys.stderr)
        mono = k.startswith("Mono/")
        w(f"    /** Figma `{k}`, CSS `.{cls}` */")
        w(f"    val {p}: CdsTextSpec = CdsTextSpec({size}f, {lh}f, {weight}, {em:g}f{', mono = true' if mono else ''})")
    w("}")
    w("")
    w("/** Corner smoothing di Figma (non applicabile con RoundedCornerShape). */")
    w(f"const val CdsCornerSmoothing: Float = {data.get('cornerSmoothing', 0.6)}f")
    w("")

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(L), encoding="utf-8")
    print(f"scritto {OUT.relative_to(ROOT)}: {len(props)} colori x {len(THEMES)} temi, "
          f"{len(space)} spazi, {len(radius)} raggi, {len(control)} controlli, {len(TEXT_STYLE_NAMES)} stili")


if __name__ == "__main__":
    main()
