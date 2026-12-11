// Clean Design System: forme con angoli continui e raggi concentrici (reference/raggi.md).

import SwiftUI

// MARK: - Forme

public extension Shape where Self == RoundedRectangle {
    /// Rettangolo con angoli continui (squircle), come il Corner smoothing 60% di Figma.
    /// Esempio: `.clipShape(.cds(CDSRadius.xl))`.
    static func cds(_ radius: CGFloat) -> RoundedRectangle {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
    }
}

public extension InsettableShape where Self == RoundedRectangle {
    /// Variante per le API che chiedono una `InsettableShape` (per esempio `strokeBorder`).
    static func cdsInsettable(_ radius: CGFloat) -> RoundedRectangle {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
    }
}

public extension View {
    /// Ritaglia la vista con angoli continui.
    func cdsCornerRadius(_ radius: CGFloat) -> some View {
        clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }

    /// Fondo pieno con angoli continui.
    func cdsBackground<S: ShapeStyle>(_ style: S, radius: CGFloat) -> some View {
        background(RoundedRectangle(cornerRadius: radius, style: .continuous).fill(style))
    }

    /// Bordo interno con angoli continui. Lo spessore conta come B nella formula concentrica.
    func cdsBorder<S: ShapeStyle>(_ style: S, radius: CGFloat, width: CGFloat = 1) -> some View {
        overlay(RoundedRectangle(cornerRadius: radius, style: .continuous).strokeBorder(style, lineWidth: width))
    }
}

// MARK: - Raggi concentrici

/// Raggio di un figlio che tocca un angolo del contenitore.
///
/// Formula: `R_interno = max(0, R_esterno - P - B)`.
///
/// Con `snap: true` (default) il risultato segue le regole di `raggi.md`:
/// - se il contenitore è una pillola (`CDSRadius.full`) anche il figlio è `CDSRadius.full`;
/// - se `P >= R_esterno` gli angoli sono indipendenti: torna `ownRadius` se lo passi, altrimenti 0;
/// - un valore fuori scala si arrotonda per difetto al token più vicino, mai per eccesso;
/// - sotto 3 pt torna 0 (un raggio da 1 o 2 si legge come un difetto).
///
/// Esempi: `concentricRadius(outer: 16, padding: 8)` = 8.
/// `concentricRadius(outer: 24, padding: 12)` = 12. `concentricRadius(outer: 16, padding: 4, border: 1)` = 8 (11 arrotondato per difetto).
///
/// - Parameters:
///   - outer: raggio del contenitore.
///   - padding: distanza tra il bordo interno del contenitore e il figlio. Con padding non uniforme passa il minore.
///   - border: spessore del bordo del contenitore (si sottrae sempre).
///   - ownRadius: raggio proprio del componente figlio, usato quando gli angoli sono indipendenti.
///   - snap: arrotonda alla scala `CDSRadius.scale`.
public func concentricRadius(
    outer: CGFloat,
    padding: CGFloat,
    border: CGFloat = 0,
    ownRadius: CGFloat? = nil,
    snap: Bool = true
) -> CGFloat {
    let raw = max(0, outer - padding - border)
    guard snap else { return raw }
    if outer >= CDSRadius.full { return CDSRadius.full }
    if padding >= outer, let ownRadius { return min(ownRadius, outer) }
    if raw < 3 { return 0 }
    return CDSRadius.scale.last(where: { $0 <= raw }) ?? 0
}

/// Raggio esterno necessario per un figlio con raggio `inner`: `inner + padding + border`.
public func concentricOuterRadius(inner: CGFloat, padding: CGFloat, border: CGFloat = 0) -> CGFloat {
    inner + padding + border
}
