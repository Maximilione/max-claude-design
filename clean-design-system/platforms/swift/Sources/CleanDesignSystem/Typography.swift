// Clean Design System: tipografia con Geist e Geist Mono.
//
// I font non sono inclusi. Copia i file .ttf o .otf (SIL Open Font License) in
// Sources/CleanDesignSystem/Resources/Fonts e chiama `CDSFont.registerFonts()` all'avvio.
// Senza i file, ogni stile usa il font di sistema con la stessa dimensione e lo stesso peso.

import SwiftUI
import CoreText
#if canImport(UIKit)
import UIKit
#endif
#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
#endif

// MARK: - Nomi PostScript

public extension CDSTextSpec {
    /// Peso SwiftUI equivalente al peso CSS.
    var fontWeight: Font.Weight {
        switch weight {
        case ..<450: return .regular
        case ..<550: return .medium
        case ..<650: return .semibold
        default: return .bold
        }
    }

    /// Nome PostScript del file Geist da usare, per esempio "Geist-SemiBold".
    var postScriptName: String {
        let family = isMono ? "GeistMono" : "Geist"
        let suffix: String
        switch weight {
        case ..<450: suffix = "Regular"
        case ..<550: suffix = "Medium"
        case ..<650: suffix = "SemiBold"
        default: suffix = "Bold"
        }
        return "\(family)-\(suffix)"
    }
}

// MARK: - Disponibilità dei font

private final class CDSFontAvailability {
    static let shared = CDSFontAvailability()
    private var cache: [String: Bool] = [:]
    private let lock = NSLock()

    func isAvailable(_ postScriptName: String) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        if let hit = cache[postScriptName] { return hit }
        #if canImport(UIKit)
        let found = UIFont(name: postScriptName, size: 12) != nil
        #elseif canImport(AppKit)
        let found = NSFont(name: postScriptName, size: 12) != nil
        #else
        let found = false
        #endif
        cache[postScriptName] = found
        return found
    }

    func reset() {
        lock.lock()
        cache.removeAll()
        lock.unlock()
    }
}

// MARK: - CDSFont

/// Stili di testo come `Font`. Esempio: `Text("Ciao").font(CDSFont.title1)`.
///
/// Con Geist registrato il font scala con Dynamic Type (`relativeTo`).
/// Senza Geist usa il font di sistema a dimensione fissa: per Dynamic Type
/// anche nel fallback, e per interlinea e tracking, usa `.cdsTextStyle(_:)`.
public enum CDSFont {
    /// Display/Hero 56/60, 600
    public static var hero: Font { font(.hero) }
    /// Title/Large 34/41, 700
    public static var titleLarge: Font { font(.titleLarge) }
    /// Title/1 28/34, 600
    public static var title1: Font { font(.title1) }
    /// Title/2 22/28, 600
    public static var title2: Font { font(.title2) }
    /// Title/3 20/25, 600
    public static var title3: Font { font(.title3) }
    /// Text/Headline 17/22, 600
    public static var headline: Font { font(.headline) }
    /// Text/Body 17/24, 400
    public static var body: Font { font(.body) }
    /// Text/Callout 16/21, 400
    public static var callout: Font { font(.callout) }
    /// Text/Subhead 15/20, 400
    public static var subhead: Font { font(.subhead) }
    /// Text/Subhead Emphasized 15/20, 500
    public static var subheadEmphasized: Font { font(.subheadEmphasized) }
    /// Text/Footnote 13/18, 400
    public static var footnote: Font { font(.footnote) }
    /// Text/Footnote Emphasized 13/18, 500
    public static var footnoteEmphasized: Font { font(.footnoteEmphasized) }
    /// Text/Caption 12/16, 500
    public static var caption: Font { font(.caption) }
    /// Mono/Numeric 15/20, Geist Mono 500
    public static var numeric: Font { font(.numeric) }

    /// Font di uno stile, con Dynamic Type se Geist è registrato.
    public static func font(_ style: CDSTextStyle) -> Font {
        let spec = style.spec
        if isGeistAvailable(for: spec) {
            return .custom(spec.postScriptName, size: spec.size, relativeTo: spec.relativeTo)
        }
        return systemFont(spec, size: spec.size)
    }

    /// Font a una dimensione già scalata (usato da `.cdsTextStyle`).
    public static func font(_ style: CDSTextStyle, scaledSize: CGFloat) -> Font {
        let spec = style.spec
        if isGeistAvailable(for: spec) {
            return .custom(spec.postScriptName, fixedSize: scaledSize)
        }
        return systemFont(spec, size: scaledSize)
    }

    /// Geist a una dimensione libera (per esempio le iniziali di un avatar). Peso CSS 400...700.
    public static func custom(size: CGFloat, weight: Int, mono: Bool = false) -> Font {
        let spec = CDSTextSpec(size: size, lineHeight: size, weight: weight, tracking: 0, isMono: mono, relativeTo: .body)
        if isGeistAvailable(for: spec) {
            return .custom(spec.postScriptName, size: size, relativeTo: .body)
        }
        return systemFont(spec, size: size)
    }

    /// `true` se il file Geist dello stile è registrato.
    public static func isGeistAvailable(for spec: CDSTextSpec) -> Bool {
        CDSFontAvailability.shared.isAvailable(spec.postScriptName)
    }

    private static func systemFont(_ spec: CDSTextSpec, size: CGFloat) -> Font {
        .system(size: size, weight: spec.fontWeight, design: spec.isMono ? .monospaced : .default)
    }

    // MARK: Registrazione

    /// Registra i file .ttf e .otf presenti in `Resources/Fonts` del pacchetto.
    /// Chiamalo una volta all'avvio, per esempio nell'`init()` della tua `App`.
    /// - Returns: il numero di file registrati.
    @discardableResult
    public static func registerFonts() -> Int {
        guard let folder = Bundle.module.url(forResource: "Fonts", withExtension: nil) else { return 0 }
        return registerFonts(in: folder)
    }

    /// Registra i font di una cartella qualsiasi, per esempio nel bundle della tua app.
    @discardableResult
    public static func registerFonts(in folder: URL) -> Int {
        let urls = (try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)) ?? []
        var count = 0
        for url in urls where ["ttf", "otf"].contains(url.pathExtension.lowercased()) {
            var error: Unmanaged<CFError>?
            if CTFontManagerRegisterFontsForURL(url as CFURL, .process, &error) {
                count += 1
            } else {
                // Già registrato o file non valido: si ignora.
                _ = error?.takeRetainedValue()
            }
        }
        CDSFontAvailability.shared.reset()
        return count
    }
}

// MARK: - Modificatore di stile completo

private struct CDSTextStyleModifier: ViewModifier {
    let style: CDSTextStyle
    @ScaledMetric var size: CGFloat
    @ScaledMetric var lineHeight: CGFloat

    init(style: CDSTextStyle) {
        self.style = style
        let spec = style.spec
        _size = ScaledMetric(wrappedValue: spec.size, relativeTo: spec.relativeTo)
        _lineHeight = ScaledMetric(wrappedValue: spec.lineHeight, relativeTo: spec.relativeTo)
    }

    func body(content: Content) -> some View {
        let spec = style.spec
        // SwiftUI non ha line-height: aggiunge lo spazio oltre l'interlinea naturale (circa 1.2 x size).
        let extra = max(0, lineHeight - size * 1.2)
        let font = CDSFont.font(style, scaledSize: size)
        return content
            .font(spec.isMono ? font.monospacedDigit() : font)
            .tracking(spec.tracking * size)
            .lineSpacing(extra)
    }
}

public extension View {
    /// Applica uno stile di testo completo: font, Dynamic Type, tracking e interlinea.
    /// Esempio: `Text("Panoramica").cdsTextStyle(.titleLarge)`.
    func cdsTextStyle(_ style: CDSTextStyle) -> some View {
        modifier(CDSTextStyleModifier(style: style))
    }
}
