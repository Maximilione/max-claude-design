// Clean Design System: componenti SwiftUI.
// Stessi nomi dei componenti Figma e delle classi `ui-*` di components.css.
// Ogni componente legge i colori da `@Environment(\.cdsPalette)`, così funziona con tutti e quattro i temi.

import SwiftUI
#if canImport(Charts)
import Charts
#endif

// MARK: - Toni

/// Tono semantico di tag, alert, feature icon e barre di avanzamento.
public enum CDSTone: String, CaseIterable, Sendable {
    case neutral, accent, info, success, warning, danger, indigo
}

public extension CDSPalette {
    /// Fondo tenue del tono (`*/low_em`).
    func background(for tone: CDSTone) -> Color {
        switch tone {
        case .neutral: return surfaceSpecialL2D3
        case .accent: return accentLowEm
        case .info: return infoLowEm
        case .success: return successLowEm
        case .warning: return warningLowEm
        case .danger: return dangerLowEm
        case .indigo: return indigoLowEm
        }
    }

    /// Testo e icone del tono (`*/med_em`).
    func foreground(for tone: CDSTone) -> Color {
        switch tone {
        case .neutral: return textHighEm
        case .accent: return accentMedEm
        case .info: return infoMedEm
        case .success: return successMedEm
        case .warning: return warningMedEm
        case .danger: return dangerMedEm
        case .indigo: return indigoMedEm
        }
    }

    /// Riempimento pieno del tono (`*/high_em`).
    func fill(for tone: CDSTone) -> Color {
        switch tone {
        case .neutral: return textMedEm
        case .accent: return accentHighEm
        case .info: return infoHighEm
        case .success: return successHighEm
        case .warning: return warningHighEm
        case .danger: return dangerHighEm
        case .indigo: return indigoHighEm
        }
    }
}

// MARK: - Pressione

/// Stile senza fondo con la sola scala di pressione (0.97). Rispetta Riduci movimento.
public struct CDSPressableButtonStyle: ButtonStyle {
    public var scale: CGFloat

    public init(scale: CGFloat = CDSMotion.pressedScale) {
        self.scale = scale
    }

    public func makeBody(configuration: Configuration) -> some View {
        CDSPressableBody(configuration: configuration, scale: scale)
    }
}

private struct CDSPressableBody: View {
    let configuration: ButtonStyleConfiguration
    let scale: CGFloat
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? scale : 1)
            .animation(reduceMotion ? nil : CDSMotion.fast, value: configuration.isPressed)
    }
}

// MARK: - Button

/// Button (Style, Size). Pillola, un solo `primary` per vista.
///
///     Button("Crea progetto") { }.buttonStyle(.cds(.primary))
///     Button("Annulla") { }.buttonStyle(.cds(.secondary, size: .sm))
public struct CDSButtonStyle: ButtonStyle {
    public enum Kind: Sendable { case primary, secondary, plain, destructive }

    public enum Size: Sendable {
        case sm, md, lg

        public var height: CGFloat {
            switch self {
            case .sm: return CDSControl.sm
            case .md: return CDSControl.md
            case .lg: return CDSControl.lg
            }
        }

        var horizontalPadding: CGFloat {
            switch self {
            case .sm: return CDSSpacing.space12
            case .md: return CDSSpacing.space16
            case .lg: return CDSSpacing.space20
            }
        }

        var textStyle: CDSTextStyle {
            switch self {
            case .sm: return .footnoteEmphasized
            case .md: return .subheadEmphasized
            case .lg: return .headline
            }
        }

        var gap: CGFloat { self == .sm ? CDSSpacing.space4 : CDSSpacing.space8 }
    }

    public var kind: Kind
    public var size: Size
    public var fullWidth: Bool

    public init(_ kind: Kind = .secondary, size: Size = .md, fullWidth: Bool = false) {
        self.kind = kind
        self.size = size
        self.fullWidth = fullWidth
    }

    public func makeBody(configuration: Configuration) -> some View {
        CDSButtonBody(configuration: configuration, kind: kind, size: size, isIcon: false, fullWidth: fullWidth)
    }
}

/// Icon Button: bottone tondo con sola icona. Dai sempre un nome accessibile:
///
///     Button { } label: { Image(systemName: "plus") }
///         .buttonStyle(.cdsIcon(.secondary))
///         .accessibilityLabel("Aggiungi")
public struct CDSIconButtonStyle: ButtonStyle {
    public var kind: CDSButtonStyle.Kind
    public var size: CDSButtonStyle.Size

    public init(_ kind: CDSButtonStyle.Kind = .secondary, size: CDSButtonStyle.Size = .md) {
        self.kind = kind
        self.size = size
    }

    public func makeBody(configuration: Configuration) -> some View {
        CDSButtonBody(configuration: configuration, kind: kind, size: size, isIcon: true, fullWidth: false)
    }
}

public extension ButtonStyle where Self == CDSButtonStyle {
    static func cds(_ kind: CDSButtonStyle.Kind = .secondary, size: CDSButtonStyle.Size = .md, fullWidth: Bool = false) -> CDSButtonStyle {
        CDSButtonStyle(kind, size: size, fullWidth: fullWidth)
    }
}

public extension ButtonStyle where Self == CDSIconButtonStyle {
    static func cdsIcon(_ kind: CDSButtonStyle.Kind = .secondary, size: CDSButtonStyle.Size = .md) -> CDSIconButtonStyle {
        CDSIconButtonStyle(kind, size: size)
    }
}

private struct CDSButtonBody: View {
    let configuration: ButtonStyleConfiguration
    let kind: CDSButtonStyle.Kind
    let size: CDSButtonStyle.Size
    let isIcon: Bool
    let fullWidth: Bool

    @Environment(\.cdsPalette) var palette
    @Environment(\.isEnabled) var isEnabled
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    @State var isHovering = false

    private var isActive: Bool { isEnabled && (isHovering || configuration.isPressed) }

    private var background: Color {
        switch kind {
        case .primary: return isActive ? palette.accentHighEmHover : palette.accentHighEm
        case .secondary: return isActive ? palette.surfaceSpecialL3D4 : palette.surfaceSpecialL2D3
        case .plain: return isActive ? palette.surfaceSpecialL2D3 : .clear
        case .destructive: return palette.dangerLowEm
        }
    }

    private var foreground: Color {
        switch kind {
        case .primary: return palette.textOnAccent
        case .secondary, .plain: return palette.accentMedEm
        case .destructive: return palette.dangerMedEm
        }
    }

    var body: some View {
        HStack(spacing: size.gap) {
            configuration.label
        }
        .font(CDSFont.font(size.textStyle))
        .lineLimit(1)
        .padding(.horizontal, isIcon ? 0 : size.horizontalPadding)
        .frame(width: isIcon ? size.height : nil, height: isIcon ? size.height : nil)
        .frame(minHeight: size.height)
        .frame(maxWidth: fullWidth ? .infinity : nil)
        .foregroundStyle(foreground)
        .background(Capsule(style: .continuous).fill(background))
        .contentShape(Capsule(style: .continuous))
        .scaleEffect(configuration.isPressed && !reduceMotion ? CDSMotion.pressedScale : 1)
        .opacity(isEnabled ? 1 : 0.4)
        .animation(reduceMotion ? nil : CDSMotion.fast, value: configuration.isPressed)
        .animation(reduceMotion ? nil : CDSMotion.fast, value: isHovering)
        .onHover { isHovering = $0 }
    }
}

// MARK: - Toggle Button

/// Toggle Button (Size, Pressed): filtri e opzioni che restano premute.
public struct CDSToggleButton: View {
    public enum Size: Sendable { case sm, md }

    private let title: String
    private let systemImage: String?
    private let size: Size
    @Binding private var isOn: Bool
    @Environment(\.cdsPalette) private var palette

    public init(_ title: String, systemImage: String? = nil, isOn: Binding<Bool>, size: Size = .md) {
        self.title = title
        self.systemImage = systemImage
        self._isOn = isOn
        self.size = size
    }

    public var body: some View {
        Button {
            isOn.toggle()
        } label: {
            HStack(spacing: 6) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: size == .sm ? 13 : 15, weight: .medium))
                        .foregroundStyle(isOn ? palette.accentMedEm : palette.textMedEm)
                }
                Text(title)
            }
            .font(size == .sm ? CDSFont.footnoteEmphasized : CDSFont.subheadEmphasized)
            .lineLimit(1)
            .foregroundStyle(isOn ? palette.accentMedEm : palette.textHighEm)
            .padding(.horizontal, size == .sm ? CDSSpacing.space12 : CDSSpacing.space16)
            .frame(minHeight: size == .sm ? CDSControl.sm : CDSControl.md)
            .background(Capsule(style: .continuous).fill(isOn ? palette.accentLowEm : palette.surfaceSpecialL0D1))
            .overlay(Capsule(style: .continuous).strokeBorder(isOn ? palette.accentHighEm : palette.borderLowEm, lineWidth: 1))
            .contentShape(Capsule(style: .continuous))
        }
        .buttonStyle(CDSPressableButtonStyle())
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}

// MARK: - Tag

/// Tag (Tone). Il tono `accent` usa i colori info, come `.ui-tag--accent`. Il dot serve per gli stati di flusso.
public struct CDSTag: View {
    private let text: String
    private let tone: CDSTone
    private let showsDot: Bool
    @Environment(\.cdsPalette) private var palette

    public init(_ text: String, tone: CDSTone = .neutral, showsDot: Bool = false) {
        self.text = text
        self.tone = tone
        self.showsDot = showsDot
    }

    private var resolvedTone: CDSTone { tone == .accent ? .info : tone }

    public var body: some View {
        HStack(spacing: 6) {
            if showsDot {
                Circle()
                    .fill(palette.foreground(for: resolvedTone))
                    .frame(width: 6, height: 6)
                    .accessibilityHidden(true)
            }
            Text(text)
                .lineLimit(1)
        }
        .font(CDSFont.caption)
        .foregroundStyle(palette.foreground(for: resolvedTone))
        .padding(.vertical, CDSSpacing.space4)
        .padding(.horizontal, CDSSpacing.space8)
        .background(RoundedRectangle(cornerRadius: CDSRadius.xs, style: .continuous).fill(palette.background(for: resolvedTone)))
    }
}

// MARK: - Chip

/// Chip (Size, Selected): filtri applicati o valori scelti, eliminabili.
public struct CDSChip: View {
    public enum Size: Sendable { case sm, md }

    private let text: String
    private let isSelected: Bool
    private let size: Size
    private let onRemove: (() -> Void)?
    @Environment(\.cdsPalette) private var palette

    public init(_ text: String, isSelected: Bool = false, size: Size = .md, onRemove: (() -> Void)? = nil) {
        self.text = text
        self.isSelected = isSelected
        self.size = size
        self.onRemove = onRemove
    }

    public var body: some View {
        let leading = size == .sm ? CDSSpacing.space8 : CDSSpacing.space12
        let trailing: CGFloat = onRemove == nil ? leading : (size == .sm ? 6 : CDSSpacing.space8)
        let radius = size == .sm ? CDSRadius.sm : CDSRadius.md

        return HStack(spacing: 6) {
            Text(text)
                .lineLimit(1)
            if let onRemove {
                Button(action: onRemove) {
                    Image(systemName: "xmark")
                        .font(.system(size: 10, weight: .semibold))
                        .frame(width: 20, height: 20)
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .opacity(0.7)
                .accessibilityLabel(Text("Rimuovi \(text)"))
            }
        }
        .font(size == .sm ? CDSFont.footnoteEmphasized : CDSFont.subheadEmphasized)
        .foregroundStyle(isSelected ? palette.accentMedEm : palette.textHighEm)
        .padding(.leading, leading)
        .padding(.trailing, trailing)
        .frame(minHeight: size == .sm ? 28 : 32)
        .background(RoundedRectangle(cornerRadius: radius, style: .continuous).fill(isSelected ? palette.accentLowEm : palette.surfaceSpecialL2D3))
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Avatar

/// Avatar (Size): iniziali o immagine in un cerchio.
public struct CDSAvatar: View {
    private let initials: String
    private let image: Image?
    private let size: CGFloat
    private let name: String?
    @Environment(\.cdsPalette) private var palette

    /// - Parameter name: nome completo per VoiceOver.
    public init(initials: String, image: Image? = nil, size: CGFloat = 32, name: String? = nil) {
        self.initials = initials
        self.image = image
        self.size = size
        self.name = name
    }

    public var body: some View {
        ZStack {
            Circle().fill(palette.surfaceSpecialL3D4)
            if let image {
                image
                    .resizable()
                    .scaledToFill()
            } else {
                Text(initials.uppercased())
                    .font(CDSFont.custom(size: (size * 13 / 32).rounded(), weight: 500))
                    .foregroundStyle(palette.textHighEm)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(name ?? initials))
    }
}

// MARK: - Stat

/// Stat: valore grande e etichetta.
public struct CDSStat: View {
    private let value: String
    private let label: String
    @Environment(\.cdsPalette) private var palette

    public init(value: String, label: String) {
        self.value = value
        self.label = label
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: CDSSpacing.space4) {
            Text(value)
                .cdsTextStyle(.title2)
                .monospacedDigit()
                .foregroundStyle(palette.textHighEm)
            Text(label)
                .font(CDSFont.footnote)
                .foregroundStyle(palette.textMedEm)
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Feature Icon

/// Feature Icon (Size, Tone): icona in un riquadro tinto. Decorativa, nascosta a VoiceOver.
public struct CDSFeatureIcon: View {
    public enum Size: Sendable { case md, lg }

    private let systemImage: String
    private let tone: CDSTone
    private let size: Size
    @Environment(\.cdsPalette) private var palette

    public init(systemImage: String, tone: CDSTone = .neutral, size: Size = .md) {
        self.systemImage = systemImage
        self.tone = tone
        self.size = size
    }

    public var body: some View {
        let box: CGFloat = size == .lg ? 56 : 40
        let icon: CGFloat = size == .lg ? 28 : 20
        let radius = size == .lg ? CDSRadius.lg : CDSRadius.md
        return Image(systemName: systemImage)
            .font(.system(size: icon * 0.85, weight: .regular))
            .frame(width: icon, height: icon)
            .foregroundStyle(palette.foreground(for: tone))
            .frame(width: box, height: box)
            .background(RoundedRectangle(cornerRadius: radius, style: .continuous).fill(palette.background(for: tone)))
            .accessibilityHidden(true)
    }
}

// MARK: - Card

/// Card: `flat` con bordo leggero, `raised` con elevazione 1. Mai una card dentro un'altra.
public enum CDSCardStyle: Sendable { case flat, raised }

private struct CDSCardModifier: ViewModifier {
    let style: CDSCardStyle
    let padding: CGFloat
    let radius: CGFloat
    @Environment(\.cdsPalette) var palette

    @ViewBuilder
    func body(content: Content) -> some View {
        let base = content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .background(RoundedRectangle(cornerRadius: radius, style: .continuous).fill(palette.surfaceSpecialL0D1))
        switch style {
        case .flat:
            base.overlay(RoundedRectangle(cornerRadius: radius, style: .continuous).strokeBorder(palette.borderLowEm, lineWidth: 1))
        case .raised:
            base.cdsElevation(1, cornerRadius: radius)
        }
    }
}

public extension View {
    /// Applica lo stile Card: fondo `surface/special/l0-d1`, raggio 16, padding 20.
    func cdsCard(_ style: CDSCardStyle = .flat, padding: CGFloat = CDSSpacing.space20, radius: CGFloat = CDSRadius.xl) -> some View {
        modifier(CDSCardModifier(style: style, padding: padding, radius: radius))
    }
}

/// Card come contenitore. Contenuto in colonna con gap 8.
public struct CDSCard<Content: View>: View {
    private let style: CDSCardStyle
    private let padding: CGFloat
    private let content: Content

    public init(_ style: CDSCardStyle = .flat, padding: CGFloat = CDSSpacing.space20, @ViewBuilder content: () -> Content) {
        self.style = style
        self.padding = padding
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: CDSSpacing.space8) {
            content
        }
        .cdsCard(style, padding: padding)
    }
}

// MARK: - Alert

/// Alert (Tone): messaggio importante dentro la pagina. Toni: info, success, warning, danger.
public struct CDSAlert: View {
    private let tone: CDSTone
    private let title: String
    private let message: String?
    private let systemImage: String?
    @Environment(\.cdsPalette) private var palette

    public init(_ title: String, message: String? = nil, tone: CDSTone = .info, systemImage: String? = nil) {
        self.title = title
        self.message = message
        self.tone = tone
        self.systemImage = systemImage
    }

    private var resolvedTone: CDSTone {
        switch tone {
        case .success, .warning, .danger: return tone
        default: return .info
        }
    }

    private var icon: String {
        if let systemImage { return systemImage }
        switch resolvedTone {
        case .success: return "checkmark.circle"
        case .warning: return "exclamationmark.triangle"
        case .danger: return "exclamationmark.octagon"
        default: return "info.circle"
        }
    }

    public var body: some View {
        HStack(alignment: .top, spacing: CDSSpacing.space12) {
            Image(systemName: icon)
                .font(.system(size: 17, weight: .regular))
                .foregroundStyle(palette.foreground(for: resolvedTone))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(CDSFont.subheadEmphasized)
                    .foregroundStyle(palette.foreground(for: resolvedTone))
                if let message {
                    Text(message)
                        .font(CDSFont.subhead)
                        .foregroundStyle(palette.textHighEm)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(CDSSpacing.space16)
        .background(RoundedRectangle(cornerRadius: CDSRadius.lg, style: .continuous).fill(palette.background(for: resolvedTone)))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Info Note

/// Info Note (Tone): nota breve in moduli e card, più discreta di Alert. Toni: `neutral` o `accent`.
public struct CDSInfoNote: View {
    private let text: String
    private let tone: CDSTone
    private let systemImage: String
    @Environment(\.cdsPalette) private var palette

    public init(_ text: String, tone: CDSTone = .neutral, systemImage: String = "info.circle") {
        self.text = text
        self.tone = tone
        self.systemImage = systemImage
    }

    private var isAccent: Bool { tone != .neutral }

    public var body: some View {
        HStack(alignment: .top, spacing: CDSSpacing.space8) {
            Image(systemName: systemImage)
                .font(.system(size: 14, weight: .regular))
                .frame(width: 16, height: 16)
                .foregroundStyle(isAccent ? palette.accentMedEm : palette.textMedEm)
                .padding(.top, 1)
                .accessibilityHidden(true)
            Text(text)
                .font(CDSFont.footnote)
                .foregroundStyle(palette.textHighEm)
            Spacer(minLength: 0)
        }
        .padding(CDSSpacing.space12)
        .background(RoundedRectangle(cornerRadius: CDSRadius.lg, style: .continuous).fill(isAccent ? palette.accentLowEm : palette.surfaceSpecialL2D3))
    }
}

// MARK: - Text Field

/// Text Field (State): alto 44, fondo `l2-d3`, focus con bordo accento, errore con bordo danger.
///
///     TextField("Nome progetto", text: $name).textFieldStyle(.cds())
public struct CDSTextFieldStyle: TextFieldStyle {
    public var isInvalid: Bool

    public init(isInvalid: Bool = false) {
        self.isInvalid = isInvalid
    }

    public func _body(configuration: TextField<Self._Label>) -> some View {
        CDSTextFieldBody(field: configuration, isInvalid: isInvalid)
    }
}

public extension TextFieldStyle where Self == CDSTextFieldStyle {
    static func cds(isInvalid: Bool = false) -> CDSTextFieldStyle {
        CDSTextFieldStyle(isInvalid: isInvalid)
    }
}

private struct CDSTextFieldBody<Field: View>: View {
    let field: Field
    let isInvalid: Bool
    @FocusState private var isFocused: Bool
    @Environment(\.cdsPalette) var palette
    @Environment(\.isEnabled) var isEnabled
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    init(field: Field, isInvalid: Bool) {
        self.field = field
        self.isInvalid = isInvalid
    }

    private var borderColor: Color {
        if isInvalid { return palette.dangerMedEm }
        return isFocused ? palette.borderFocus : .clear
    }

    var body: some View {
        field
            .focused($isFocused)
            .font(CDSFont.body)
            .foregroundStyle(palette.textHighEm)
            .tint(palette.accentHighEm)
            .padding(.horizontal, CDSSpacing.space12)
            .frame(minHeight: CDSControl.lg)
            .background(
                RoundedRectangle(cornerRadius: CDSRadius.md, style: .continuous)
                    .fill(isFocused ? palette.surfaceSpecialL0D1 : palette.surfaceSpecialL2D3)
            )
            .overlay(
                RoundedRectangle(cornerRadius: CDSRadius.md, style: .continuous)
                    .strokeBorder(borderColor, lineWidth: 1.5)
            )
            .opacity(isEnabled ? 1 : 0.4)
            .animation(reduceMotion ? nil : CDSMotion.fast, value: isFocused)
    }
}

/// Campo con etichetta, testo di aiuto ed errore (`.ui-field`).
public struct CDSField<Content: View>: View {
    private let label: String
    private let help: String?
    private let error: String?
    private let content: Content
    @Environment(\.cdsPalette) private var palette

    public init(_ label: String, help: String? = nil, error: String? = nil, @ViewBuilder content: () -> Content) {
        self.label = label
        self.help = help
        self.error = error
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(CDSFont.footnoteEmphasized)
                .foregroundStyle(palette.textMedEm)
            content
                .textFieldStyle(.cds(isInvalid: error != nil))
                .accessibilityLabel(Text(label))
            if let error {
                Text(error)
                    .font(CDSFont.footnote)
                    .foregroundStyle(palette.dangerMedEm)
            } else if let help {
                Text(help)
                    .font(CDSFont.footnote)
                    .foregroundStyle(palette.textMedEm)
            }
        }
    }
}

// MARK: - Toggle

/// Toggle di sistema con tinta `success/high_em` (verde quando attivo).
///
///     Toggle("Notifiche", isOn: $on).toggleStyle(.cds)
public struct CDSToggleStyle: ToggleStyle {
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        CDSToggleBody(configuration: configuration)
    }
}

public extension ToggleStyle where Self == CDSToggleStyle {
    static var cds: CDSToggleStyle { CDSToggleStyle() }
}

private struct CDSToggleBody: View {
    let configuration: ToggleStyleConfiguration
    @Environment(\.cdsPalette) var palette

    var body: some View {
        Toggle(configuration)
            .toggleStyle(.switch)
            .tint(palette.successHighEm)
            .font(CDSFont.body)
            .foregroundStyle(palette.textHighEm)
    }
}

private struct CDSToggleTintModifier: ViewModifier {
    @Environment(\.cdsPalette) var palette

    func body(content: Content) -> some View {
        content.tint(palette.successHighEm)
    }
}

public extension View {
    /// Tinta dei Toggle di sistema: `success/high_em`.
    func cdsToggleTint() -> some View {
        modifier(CDSToggleTintModifier())
    }
}

// MARK: - Radio

/// Indicatore radio (Size, Selected): cerchio 22 (o 18), pieno accento quando selezionato.
public struct CDSRadioIndicator: View {
    public enum Size: Sendable { case sm, md }

    private let isSelected: Bool
    private let size: Size
    @Environment(\.cdsPalette) private var palette

    public init(isSelected: Bool, size: Size = .md) {
        self.isSelected = isSelected
        self.size = size
    }

    public var body: some View {
        let outer: CGFloat = size == .sm ? 18 : 22
        let dot: CGFloat = size == .sm ? 6 : 8
        return ZStack {
            if isSelected {
                Circle().fill(palette.accentHighEm)
                Circle().fill(palette.textOnAccent).frame(width: dot, height: dot)
            } else {
                Circle().fill(palette.surfaceSpecialL0D1)
                Circle().strokeBorder(palette.borderMedEm, lineWidth: 1.5)
            }
        }
        .frame(width: outer, height: outer)
        .accessibilityHidden(true)
    }
}

/// Opzione di un `CDSRadioGroup`.
public struct CDSRadioOption<Value: Hashable>: Identifiable {
    public let value: Value
    public let title: String
    public let subtitle: String?

    public var id: Value { value }

    public init(_ title: String, value: Value, subtitle: String? = nil) {
        self.title = title
        self.value = value
        self.subtitle = subtitle
    }
}

/// Radio Group: 2-5 opzioni con legend. `axis: .horizontal` per la variante in riga.
public struct CDSRadioGroup<Value: Hashable>: View {
    private let legend: String?
    private let options: [CDSRadioOption<Value>]
    private let axis: Axis
    @Binding private var selection: Value
    @Environment(\.cdsPalette) private var palette

    public init(_ legend: String? = nil, selection: Binding<Value>, options: [CDSRadioOption<Value>], axis: Axis = .vertical) {
        self.legend = legend
        self._selection = selection
        self.options = options
        self.axis = axis
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            if let legend {
                Text(legend)
                    .font(CDSFont.subheadEmphasized)
                    .foregroundStyle(palette.textHighEm)
                    .accessibilityAddTraits(.isHeader)
            }
            if axis == .vertical {
                VStack(alignment: .leading, spacing: CDSSpacing.space4) { rows }
            } else {
                HStack(alignment: .top, spacing: CDSSpacing.space24) { rows }
            }
        }
        .accessibilityElement(children: .contain)
    }

    private var rows: some View {
        ForEach(options) { option in
            CDSRadioRow(
                title: option.title,
                subtitle: option.subtitle,
                isSelected: selection == option.value,
                fillsWidth: axis == .vertical
            ) {
                selection = option.value
            }
        }
    }
}

private struct CDSRadioRow: View {
    let title: String
    let subtitle: String?
    let isSelected: Bool
    let fillsWidth: Bool
    let action: () -> Void
    @Environment(\.cdsPalette) var palette

    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: CDSSpacing.space12) {
                CDSRadioIndicator(isSelected: isSelected)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(CDSFont.body)
                        .foregroundStyle(palette.textHighEm)
                    if let subtitle {
                        Text(subtitle)
                            .font(CDSFont.footnote)
                            .foregroundStyle(palette.textMedEm)
                    }
                }
                if fillsWidth { Spacer(minLength: 0) }
            }
            .padding(.vertical, CDSSpacing.space8)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// Radio Card (Selected): scelte importanti come piani o modalità.
public struct CDSRadioCard<Value: Hashable>: View {
    private let value: Value
    private let title: String
    private let description: String?
    private let trailing: String?
    @Binding private var selection: Value
    @Environment(\.cdsPalette) private var palette
    @State private var isHovering = false

    public init(_ title: String, value: Value, selection: Binding<Value>, description: String? = nil, trailing: String? = nil) {
        self.title = title
        self.value = value
        self._selection = selection
        self.description = description
        self.trailing = trailing
    }

    private var isSelected: Bool { selection == value }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: CDSRadius.lg, style: .continuous)
        return Button {
            selection = value
        } label: {
            HStack(alignment: .top, spacing: CDSSpacing.space12) {
                CDSRadioIndicator(isSelected: isSelected)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(CDSFont.headline)
                        .foregroundStyle(palette.textHighEm)
                    if let description {
                        Text(description)
                            .font(CDSFont.footnote)
                            .foregroundStyle(palette.textMedEm)
                    }
                }
                Spacer(minLength: 0)
                if let trailing {
                    Text(trailing)
                        .font(CDSFont.headline)
                        .monospacedDigit()
                        .foregroundStyle(isSelected ? palette.accentMedEm : palette.textHighEm)
                }
            }
            .padding(CDSSpacing.space16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(shape.fill(isSelected ? palette.accentLowEm : palette.surfaceSpecialL0D1))
            .overlay(
                shape.strokeBorder(
                    isSelected ? palette.accentHighEm : (isHovering ? palette.borderMedEm : palette.borderLowEm),
                    lineWidth: isSelected ? 2 : 1
                )
            )
            .contentShape(shape)
        }
        .buttonStyle(CDSPressableButtonStyle(scale: 1))
        .onHover { isHovering = $0 }
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - List

/// Contenitore di una lista (`.ui-list`): fondo `l0-d1`, raggio 16, bordo leggero, righe a filo.
public struct CDSList<Content: View>: View {
    private let content: Content
    @Environment(\.cdsPalette) private var palette

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: CDSRadius.xl, style: .continuous)
        return VStack(spacing: 0) { content }
            .background(shape.fill(palette.surfaceSpecialL0D1))
            .clipShape(shape)
            .overlay(shape.strokeBorder(palette.borderLowEm, lineWidth: 1))
    }
}

/// Separatore tra le righe, rientrato di 50 come in CSS.
public struct CDSListDivider: View {
    private let inset: CGFloat
    @Environment(\.cdsPalette) private var palette

    public init(inset: CGFloat = 50) {
        self.inset = inset
    }

    public var body: some View {
        Rectangle()
            .fill(palette.borderLowEm)
            .frame(height: 1)
            .padding(.leading, inset)
            .accessibilityHidden(true)
    }
}

/// List Row (Trailing): icona, titolo, sottotitolo, contenuto a destra e chevron.
public struct CDSListRow<Trailing: View>: View {
    private let title: String
    private let subtitle: String?
    private let systemImage: String?
    private let showsChevron: Bool
    private let trailing: Trailing
    @Environment(\.cdsPalette) private var palette

    public init(
        _ title: String,
        subtitle: String? = nil,
        systemImage: String? = nil,
        showsChevron: Bool = false,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
        self.showsChevron = showsChevron
        self.trailing = trailing()
    }

    public var body: some View {
        HStack(spacing: CDSSpacing.space12) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 19, weight: .regular))
                    .frame(width: 22)
                    .foregroundStyle(palette.accentMedEm)
                    .accessibilityHidden(true)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(CDSFont.body)
                    .foregroundStyle(palette.textHighEm)
                if let subtitle {
                    Text(subtitle)
                        .font(CDSFont.footnote)
                        .foregroundStyle(palette.textMedEm)
                }
            }
            Spacer(minLength: CDSSpacing.space8)
            trailing
                .font(CDSFont.body)
                .foregroundStyle(palette.textMedEm)
            if showsChevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(palette.textLowEm)
                    .accessibilityHidden(true)
            }
        }
        .padding(.vertical, CDSSpacing.space12)
        .padding(.horizontal, CDSSpacing.space16)
        .frame(minHeight: CDSControl.lg)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }
}

public extension CDSListRow where Trailing == EmptyView {
    init(_ title: String, subtitle: String? = nil, systemImage: String? = nil, showsChevron: Bool = false) {
        self.init(title, subtitle: subtitle, systemImage: systemImage, showsChevron: showsChevron) { EmptyView() }
    }
}

public extension CDSListRow where Trailing == Text {
    /// Riga con un valore testuale a destra.
    init(_ title: String, subtitle: String? = nil, systemImage: String? = nil, value: String, showsChevron: Bool = false) {
        self.init(title, subtitle: subtitle, systemImage: systemImage, showsChevron: showsChevron) { Text(value) }
    }
}

// MARK: - Progress Bar

/// Progress Bar (Tone, Value): barra alta 6 con percentuale in mono.
public struct CDSProgressBar: View {
    private let value: Double
    private let tone: CDSTone
    private let showsPercent: Bool
    private let label: String
    @Environment(\.cdsPalette) private var palette

    /// - Parameter value: da 0 a 1.
    public init(value: Double, tone: CDSTone = .accent, showsPercent: Bool = true, label: String = "Avanzamento") {
        self.value = value
        self.tone = tone
        self.showsPercent = showsPercent
        self.label = label
    }

    private var clamped: Double { min(max(value, 0), 1) }
    private var percent: Int { Int((clamped * 100).rounded()) }

    public var body: some View {
        HStack(spacing: 10) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule(style: .continuous).fill(palette.surfaceSpecialL2D3)
                    Capsule(style: .continuous)
                        .fill(palette.fill(for: tone == .neutral ? .accent : tone))
                        .frame(width: geo.size.width * CGFloat(clamped))
                }
            }
            .frame(height: 6)
            if showsPercent {
                Text(verbatim: "\(percent)%")
                    .font(CDSFont.custom(size: 13, weight: 500, mono: true))
                    .monospacedDigit()
                    .foregroundStyle(palette.textMedEm)
                    .frame(width: 40, alignment: .trailing)
            }
        }
        .frame(minWidth: 150)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(label))
        .accessibilityValue(Text(verbatim: "\(percent)%"))
    }
}

// MARK: - KPI Card

/// Sparkline: linea dei valori, scalata tra minimo e massimo.
public struct CDSSparkline: Shape {
    public var values: [Double]

    public init(values: [Double]) {
        self.values = values
    }

    public func path(in rect: CGRect) -> Path {
        var path = Path()
        guard values.count > 1, let low = values.min(), let high = values.max() else { return path }
        let span = high - low == 0 ? 1 : high - low
        let inset: CGFloat = 2
        let usable = max(0, rect.height - inset * 2)
        for (index, value) in values.enumerated() {
            let x = rect.minX + rect.width * CGFloat(index) / CGFloat(values.count - 1)
            let y = rect.maxY - inset - usable * CGFloat((value - low) / span)
            if index == 0 {
                path.move(to: CGPoint(x: x, y: y))
            } else {
                path.addLine(to: CGPoint(x: x, y: y))
            }
        }
        return path
    }
}

/// KPI Card (Trend): etichetta, valore, variazione in un tag, sparkline 76x32 e didascalia.
public struct CDSKpiCard: View {
    public enum Trend: Sendable { case up, down, neutral }

    private let label: String
    private let value: String
    private let delta: String?
    private let trend: Trend
    private let caption: String?
    private let data: [Double]
    @Environment(\.cdsPalette) private var palette

    public init(_ label: String, value: String, delta: String? = nil, trend: Trend = .neutral, caption: String? = nil, data: [Double] = []) {
        self.label = label
        self.value = value
        self.delta = delta
        self.trend = trend
        self.caption = caption
        self.data = data
    }

    private var sparkColor: Color {
        switch trend {
        case .up: return palette.chart4
        case .down: return palette.dangerHighEm
        case .neutral: return palette.chart1
        }
    }

    private var deltaTone: CDSTone {
        switch trend {
        case .up: return .success
        case .down: return .danger
        case .neutral: return .neutral
        }
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: CDSSpacing.space8) {
            Text(label)
                .font(CDSFont.footnote)
                .foregroundStyle(palette.textMedEm)
            ViewThatFits(in: .horizontal) {
                row(showsSpark: !data.isEmpty)
                row(showsSpark: false)
            }
            if let caption {
                Text(caption)
                    .font(CDSFont.caption)
                    .foregroundStyle(palette.textMedEm)
            }
        }
        .cdsCard(.flat)
        .accessibilityElement(children: .combine)
    }

    private func row(showsSpark: Bool) -> some View {
        HStack(alignment: .bottom, spacing: CDSSpacing.space8) {
            Text(value)
                .cdsTextStyle(.title1)
                .monospacedDigit()
                .lineLimit(1)
                .fixedSize()
                .foregroundStyle(palette.textHighEm)
            if let delta {
                CDSTag(delta, tone: deltaTone)
                    .fixedSize()
                    .padding(.bottom, 6)
            }
            if showsSpark {
                Spacer(minLength: CDSSpacing.space8)
                CDSSparkline(values: data)
                    .stroke(sparkColor, style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
                    .frame(width: 76, height: 32)
                    .accessibilityHidden(true)
            }
        }
    }
}

// MARK: - Bar Chart

/// Un gruppo del grafico a barre: barra `chart/1` con sopra, se presente, `chart/2`.
public struct CDSBarDatum: Identifiable, Hashable {
    public let label: String
    public let primary: Double
    public let secondary: Double

    public var id: String { label }

    public init(_ label: String, primary: Double, secondary: Double = 0) {
        self.label = label
        self.primary = primary
        self.secondary = secondary
    }
}

/// Bar Chart Card: barre impilate `chart/1` e `chart/2`, griglia `chart/grid`, etichette 12 in `text/med_em`.
/// Usa Swift Charts quando disponibile. Mettilo in una card con `.cdsCard()`.
public struct CDSBarChart: View {
    private let data: [CDSBarDatum]
    private let primaryName: String
    private let secondaryName: String?
    private let title: String?
    private let subtitle: String?
    private let height: CGFloat
    @Environment(\.cdsPalette) private var palette

    public init(
        _ data: [CDSBarDatum],
        primaryName: String,
        secondaryName: String? = nil,
        title: String? = nil,
        subtitle: String? = nil,
        height: CGFloat = 180
    ) {
        self.data = data
        self.primaryName = primaryName
        self.secondaryName = secondaryName
        self.title = title
        self.subtitle = subtitle
        self.height = height
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: CDSSpacing.space16) {
            HStack(alignment: .top, spacing: CDSSpacing.space12) {
                if title != nil || subtitle != nil {
                    VStack(alignment: .leading, spacing: 2) {
                        if let title {
                            Text(title)
                                .font(CDSFont.title3)
                                .foregroundStyle(palette.textHighEm)
                        }
                        if let subtitle {
                            Text(subtitle)
                                .font(CDSFont.footnote)
                                .foregroundStyle(palette.textMedEm)
                        }
                    }
                }
                Spacer(minLength: 0)
                legend
            }
            plot
                .frame(height: height)
        }
    }

    private var legend: some View {
        HStack(spacing: CDSSpacing.space12) {
            legendItem(primaryName, color: palette.chart1)
            if let secondaryName {
                legendItem(secondaryName, color: palette.chart2)
            }
        }
        .font(CDSFont.caption)
        .foregroundStyle(palette.textMedEm)
    }

    private func legendItem(_ name: String, color: Color) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(name)
        }
    }

    #if canImport(Charts)
    private var plot: some View {
        Chart {
            ForEach(data) { item in
                BarMark(
                    x: .value("Etichetta", item.label),
                    y: .value(primaryName, item.primary),
                    width: .fixed(28)
                )
                .foregroundStyle(palette.chart1)
                .cornerRadius(item.secondary > 0 ? 0 : 6)
                if item.secondary > 0 {
                    BarMark(
                        x: .value("Etichetta", item.label),
                        y: .value(secondaryName ?? "Serie 2", item.secondary),
                        width: .fixed(28)
                    )
                    .foregroundStyle(palette.chart2)
                    .cornerRadius(6)
                }
            }
        }
        .chartLegend(.hidden)
        .chartYAxis {
            AxisMarks(position: .leading, values: .automatic(desiredCount: 3)) { _ in
                AxisGridLine(stroke: StrokeStyle(lineWidth: 1))
                    .foregroundStyle(palette.chartGrid)
                AxisValueLabel()
                    .font(CDSFont.caption)
                    .foregroundStyle(palette.textMedEm)
            }
        }
        .chartXAxis {
            AxisMarks { _ in
                AxisValueLabel()
                    .font(CDSFont.caption)
                    .foregroundStyle(palette.textMedEm)
            }
        }
    }
    #else
    private var plot: some View {
        let maxValue = max(data.map { $0.primary + $0.secondary }.max() ?? 1, 1)
        return GeometryReader { geo in
            let plotHeight = max(0, geo.size.height - 22)
            ZStack(alignment: .topLeading) {
                ForEach(0..<3) { line in
                    Rectangle()
                        .fill(palette.chartGrid)
                        .frame(height: 1)
                        .offset(y: plotHeight * CGFloat(line) / 2)
                }
                HStack(alignment: .bottom, spacing: CDSSpacing.space8) {
                    ForEach(data) { item in
                        VStack(spacing: 0) {
                            Spacer(minLength: 0)
                            if item.secondary > 0 {
                                CDSTopRoundedRectangle(radius: 6)
                                    .fill(palette.chart2)
                                    .frame(width: 28, height: plotHeight * CGFloat(item.secondary / maxValue))
                                    .padding(.bottom, 2)
                            }
                            Group {
                                if item.secondary > 0 {
                                    Rectangle().fill(palette.chart1)
                                } else {
                                    CDSTopRoundedRectangle(radius: 6).fill(palette.chart1)
                                }
                            }
                            .frame(width: 28, height: plotHeight * CGFloat(item.primary / maxValue))
                            Text(item.label)
                                .font(CDSFont.caption)
                                .foregroundStyle(palette.textMedEm)
                                .frame(height: 22)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
    }
    #endif
}

/// Rettangolo con raggio solo sugli angoli in alto (barre dei grafici, bottom sheet).
public struct CDSTopRoundedRectangle: Shape {
    public var radius: CGFloat

    public init(radius: CGFloat) {
        self.radius = radius
    }

    public func path(in rect: CGRect) -> Path {
        let r = min(radius, rect.width / 2, rect.height)
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + r))
        path.addArc(center: CGPoint(x: rect.minX + r, y: rect.minY + r), radius: r,
                    startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
        path.addLine(to: CGPoint(x: rect.maxX - r, y: rect.minY))
        path.addArc(center: CGPoint(x: rect.maxX - r, y: rect.minY + r), radius: r,
                    startAngle: .degrees(270), endAngle: .degrees(360), clockwise: false)
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Segmented

/// Segmento di `CDSSegmented`.
public struct CDSSegment<Value: Hashable>: Identifiable {
    public let value: Value
    public let title: String
    public var id: Value { value }

    public init(_ title: String, value: Value) {
        self.title = title
        self.value = value
    }
}

/// Segmented Control: `Picker` di sistema con stile `.segmented`.
public struct CDSSegmented<Value: Hashable>: View {
    private let label: String
    private let segments: [CDSSegment<Value>]
    @Binding private var selection: Value

    public init(_ label: String, selection: Binding<Value>, segments: [CDSSegment<Value>]) {
        self.label = label
        self._selection = selection
        self.segments = segments
    }

    public var body: some View {
        Picker(label, selection: $selection) {
            ForEach(segments) { segment in
                Text(segment.title).tag(segment.value)
            }
        }
        .pickerStyle(.segmented)
        .labelsHidden()
        .font(CDSFont.subhead)
    }
}

// MARK: - Table (iPad e macOS)

/// Colonna di una tabella. `width: nil` = colonna flessibile. Le colonne numeriche vanno a destra in mono.
public struct CDSTableColumn: Identifiable, Hashable {
    public let title: String
    public let width: CGFloat?
    public let isNumeric: Bool

    public var id: String { title }
    public var alignment: Alignment { isNumeric ? .trailing : .leading }

    public init(_ title: String, width: CGFloat? = nil, isNumeric: Bool = false) {
        self.title = title
        self.width = width
        self.isNumeric = isNumeric
    }
}

private extension View {
    func cdsTableCellFrame(_ column: CDSTableColumn) -> some View {
        self
            .lineLimit(1)
            .frame(width: column.width.map { max(0, $0 - CDSSpacing.space16 * 2) }, alignment: column.alignment)
            .frame(maxWidth: column.width == nil ? .infinity : nil, alignment: column.alignment)
            .padding(.horizontal, CDSSpacing.space16)
    }
}

/// Contenitore della tabella: raggio 16, bordo leggero, righe a filo con clip.
public struct CDSTable<Content: View>: View {
    private let content: Content
    @Environment(\.cdsPalette) private var palette

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: CDSRadius.xl, style: .continuous)
        return VStack(spacing: 0) { content }
            .font(CDSFont.subhead)
            .foregroundStyle(palette.textHighEm)
            .background(shape.fill(palette.surfaceSpecialL0D1))
            .clipShape(shape)
            .overlay(shape.strokeBorder(palette.borderLowEm, lineWidth: 1))
    }
}

/// Table Header Cell: riga alta 40 su `l1-d0`, testo 13/500 `text/med_em`.
public struct CDSTableHeader: View {
    private let columns: [CDSTableColumn]
    @Environment(\.cdsPalette) private var palette

    public init(columns: [CDSTableColumn]) {
        self.columns = columns
    }

    public var body: some View {
        HStack(spacing: 0) {
            ForEach(columns) { column in
                Text(column.title)
                    .font(CDSFont.footnoteEmphasized)
                    .foregroundStyle(palette.textMedEm)
                    .cdsTableCellFrame(column)
            }
        }
        .frame(height: 40)
        .background(palette.surfaceSpecialL1D0)
        .overlay(alignment: .top) { Rectangle().fill(palette.borderLowEm).frame(height: 1) }
        .overlay(alignment: .bottom) { Rectangle().fill(palette.borderLowEm).frame(height: 1) }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}

/// Table Cell: contenuto di una colonna. Per il testo usa `CDSTableCell(column, text:)`.
public struct CDSTableCell<Content: View>: View {
    private let column: CDSTableColumn
    private let content: Content

    public init(_ column: CDSTableColumn, @ViewBuilder content: () -> Content) {
        self.column = column
        self.content = content()
    }

    public var body: some View {
        content.cdsTableCellFrame(column)
    }
}

public extension CDSTableCell where Content == Text {
    init(_ column: CDSTableColumn, text: String) {
        self.column = column
        self.content = Text(text).font(column.isNumeric ? CDSFont.numeric.monospacedDigit() : CDSFont.subhead)
    }
}

/// Table Row: alta 56, separatore in basso, hover `l1-d0`, selezionata `accent/low_em`.
public struct CDSTableRow<Content: View>: View {
    private let isSelected: Bool
    private let content: Content
    @Environment(\.cdsPalette) private var palette
    @State private var isHovering = false

    public init(isSelected: Bool = false, @ViewBuilder content: () -> Content) {
        self.isSelected = isSelected
        self.content = content()
    }

    private var background: Color {
        if isSelected { return palette.accentLowEm }
        return isHovering ? palette.surfaceSpecialL1D0 : .clear
    }

    public var body: some View {
        HStack(spacing: 0) { content }
            .frame(minHeight: 56)
            .background(background)
            .overlay(alignment: .bottom) { Rectangle().fill(palette.borderLowEm).frame(height: 1) }
            .contentShape(Rectangle())
            .onHover { isHovering = $0 }
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
