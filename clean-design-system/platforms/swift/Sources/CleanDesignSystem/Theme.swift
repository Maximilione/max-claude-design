// Clean Design System: temi, palette nell'environment, elevazione, vetro, movimento.

import SwiftUI
#if canImport(UIKit)
import UIKit
#endif
#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
#endif

// MARK: - Colori dinamici

public extension CDSRGBA {
    #if canImport(UIKit) && !os(watchOS)
    var uiColor: UIColor {
        UIColor(red: CGFloat(red), green: CGFloat(green), blue: CGFloat(blue), alpha: CGFloat(alpha))
    }
    #endif

    #if canImport(AppKit) && !targetEnvironment(macCatalyst)
    var nsColor: NSColor {
        NSColor(srgbRed: CGFloat(red), green: CGFloat(green), blue: CGFloat(blue), alpha: CGFloat(alpha))
    }
    #endif
}

public extension Color {
    /// Colore che si risolve da solo in base all'aspetto del sistema (chiaro o scuro).
    static func cdsDynamic(light: CDSRGBA, dark: CDSRGBA) -> Color {
        #if canImport(UIKit) && !os(watchOS)
        let light = light.uiColor
        let dark = dark.uiColor
        return Color(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? dark : light
        })
        #elseif canImport(AppKit) && !targetEnvironment(macCatalyst)
        let light = light.nsColor
        let dark = dark.nsColor
        return Color(nsColor: NSColor(name: nil) { appearance in
            let match = appearance.bestMatch(from: [.aqua, .darkAqua, .vibrantLight, .vibrantDark])
            return (match == .darkAqua || match == .vibrantDark) ? dark : light
        })
        #else
        return light.color
        #endif
    }
}

// MARK: - Tema

/// I quattro temi del Clean Design System, più `system` (light o dark secondo il sistema).
public enum CDSTheme: String, CaseIterable, Identifiable, Sendable {
    case system, light, dark, graphite, midnight

    public var id: String { rawValue }

    public var palette: CDSPalette {
        switch self {
        case .system: return .system
        case .light: return .light
        case .dark: return .dark
        case .graphite: return .graphite
        case .midnight: return .midnight
        }
    }

    /// Schema colore da forzare. `nil` per `system`.
    public var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light, .graphite: return .light
        case .dark, .midnight: return .dark
        }
    }
}

private struct CDSPaletteKey: EnvironmentKey {
    static let defaultValue: CDSPalette = .system
}

private struct CDSThemeKey: EnvironmentKey {
    static let defaultValue: CDSTheme = .system
}

public extension EnvironmentValues {
    /// Palette attiva. Di default segue il sistema (light o dark).
    var cdsPalette: CDSPalette {
        get { self[CDSPaletteKey.self] }
        set { self[CDSPaletteKey.self] = newValue }
    }

    /// Tema attivo.
    var cdsTheme: CDSTheme {
        get { self[CDSThemeKey.self] }
        set { self[CDSThemeKey.self] = newValue }
    }
}

private struct CDSThemeModifier: ViewModifier {
    let theme: CDSTheme
    let appliesToWindow: Bool

    @ViewBuilder
    func body(content: Content) -> some View {
        if let scheme = theme.colorScheme {
            let themed = content
                .environment(\.cdsPalette, theme.palette)
                .environment(\.cdsTheme, theme)
                .environment(\.colorScheme, scheme)
            if appliesToWindow {
                themed.preferredColorScheme(scheme)
            } else {
                themed
            }
        } else {
            content
                .environment(\.cdsPalette, .system)
                .environment(\.cdsTheme, .system)
        }
    }
}

public extension View {
    /// Applica un tema a questa vista e ai figli.
    ///
    /// - `system`: palette dinamica, segue l'aspetto del sistema.
    /// - `light`, `graphite`: schema chiaro. `dark`, `midnight`: schema scuro.
    /// - `appliesToWindow`: se `true` imposta anche `preferredColorScheme`
    ///   (barre di sistema, sheet). Mettilo a `false` per temi diversi nella stessa finestra, per esempio nelle anteprime.
    func cdsTheme(_ theme: CDSTheme, appliesToWindow: Bool = true) -> some View {
        modifier(CDSThemeModifier(theme: theme, appliesToWindow: appliesToWindow))
    }
}

// MARK: - Movimento

public enum CDSMotion {
    /// Pannelli e sheet: 350 ms, `--ease`.
    public static var panel: Animation {
        let c = CDSMotionTokens.ease
        return .timingCurve(c.0, c.1, c.2, c.3, duration: CDSMotionTokens.durationSlow)
    }

    /// Stati di base (toggle, selezioni): 250 ms, `--ease-out`.
    public static var base: Animation {
        let c = CDSMotionTokens.easeOut
        return .timingCurve(c.0, c.1, c.2, c.3, duration: CDSMotionTokens.durationBase)
    }

    /// Hover e pressione: 150 ms, `--ease-out`.
    public static var fast: Animation {
        let c = CDSMotionTokens.easeOut
        return .timingCurve(c.0, c.1, c.2, c.3, duration: CDSMotionTokens.durationFast)
    }

    /// Scala dei bottoni premuti.
    public static let pressedScale: CGFloat = 0.97
}

// MARK: - Elevazione

private struct CDSElevationModifier: ViewModifier {
    let level: Int
    let cornerRadius: CGFloat
    @Environment(\.cdsPalette) var palette
    @Environment(\.colorScheme) var systemScheme

    @ViewBuilder
    func body(content: Content) -> some View {
        let isDark = (palette.colorScheme ?? systemScheme) == .dark
        let clamped = min(max(level, 1), 6)
        let layers = (isDark ? CDSElevationTokens.darkOverrides[clamped] : nil)
            ?? CDSElevationTokens.light[clamped] ?? []
        let ring = layers.first { $0.blur == 0 && $0.spread > 0 }
        let shadows = layers.filter { !($0.blur == 0 && $0.spread > 0) }
        let a = shadows.count > 0 ? shadows[0] : nil
        let b = shadows.count > 1 ? shadows[1] : nil

        content
            .overlay {
                if let ring {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(ring.color.color, lineWidth: ring.spread)
                        .allowsHitTesting(false)
                }
            }
            // SwiftUI non ha lo spread: il blur CSS diventa raggio blur / 2.
            .shadow(color: a?.color.color ?? .clear, radius: (a?.blur ?? 0) / 2, x: a?.x ?? 0, y: a?.y ?? 0)
            .shadow(color: b?.color.color ?? .clear, radius: (b?.blur ?? 0) / 2, x: b?.x ?? 0, y: b?.y ?? 0)
    }
}

public extension View {
    /// Ombra del livello 1...6 (`--elevation-*`). Nei temi scuri il livello 1 diventa un anello sottile.
    /// - Parameter cornerRadius: raggio della forma, usato per l'anello nei temi scuri.
    func cdsElevation(_ level: Int, cornerRadius: CGFloat = CDSRadius.xl) -> some View {
        modifier(CDSElevationModifier(level: level, cornerRadius: cornerRadius))
    }
}

// MARK: - Vetro

/// Materiale del vetro: `thin` per barre e tab bar, `regular` per popover e pannelli.
public enum CDSGlassMaterial: Sendable {
    case thin, regular
}

private struct CDSGlassModifier<S: Shape>: ViewModifier {
    let shape: S
    let material: CDSGlassMaterial
    @Environment(\.cdsPalette) var palette
    @Environment(\.accessibilityReduceTransparency) var reduceTransparency

    @ViewBuilder
    func body(content: Content) -> some View {
        content.background {
            if reduceTransparency {
                shape.fill(palette.surfaceSpecialL0D2)
            } else {
                ZStack {
                    switch material {
                    case .thin: shape.fill(.ultraThinMaterial)
                    case .regular: shape.fill(.regularMaterial)
                    }
                    // surface/glass sopra il materiale: stessa tinta del CSS (72%).
                    shape.fill(palette.surfaceGlass)
                }
            }
        }
    }
}

public extension View {
    /// Vetro (`surface/glass` + materiale). Solo per barre, tab bar e popover, mai su card o contenuto.
    func cdsGlass(_ material: CDSGlassMaterial = .thin) -> some View {
        modifier(CDSGlassModifier(shape: Rectangle(), material: material))
    }

    /// Vetro con una forma, per esempio `Capsule()` per la tab bar mobile.
    func cdsGlass<S: Shape>(in shape: S, material: CDSGlassMaterial = .thin) -> some View {
        modifier(CDSGlassModifier(shape: shape, material: material))
    }
}
