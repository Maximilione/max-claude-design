// Clean Design System: anteprime Xcode dei componenti nei quattro temi.

#if DEBUG
import SwiftUI

/// Galleria dei componenti, usata dalle anteprime.
struct CDSPreviewGallery: View {
    @Environment(\.cdsPalette) var palette
    @State var filterOn = true
    @State var notifications = true
    @State var plan = "pro"
    @State var period = "week"
    @State var name = ""
    @State var priority = 1

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: CDSSpacing.space24) {
                Text("Panoramica")
                    .cdsTextStyle(.titleLarge)
                    .foregroundStyle(palette.textHighEm)

                HStack(spacing: CDSSpacing.space8) {
                    Button("Crea progetto") {}.buttonStyle(.cds(.primary))
                    Button("Esporta dati") {}.buttonStyle(.cds(.secondary))
                    Button("Annulla") {}.buttonStyle(.cds(.plain))
                    Button {
                    } label: {
                        Image(systemName: "plus")
                    }
                    .buttonStyle(.cdsIcon(.secondary))
                    .accessibilityLabel("Aggiungi")
                }

                HStack(spacing: CDSSpacing.space8) {
                    Button("Piccolo") {}.buttonStyle(.cds(.secondary, size: .sm))
                    Button("Grande") {}.buttonStyle(.cds(.primary, size: .lg))
                    Button("Elimina") {}.buttonStyle(.cds(.destructive))
                    Button("Disattivo") {}.buttonStyle(.cds(.primary)).disabled(true)
                }

                HStack(spacing: CDSSpacing.space8) {
                    CDSToggleButton("Solo attivi", systemImage: "line.3.horizontal.decrease", isOn: $filterOn)
                    CDSTag("Bozza")
                    CDSTag("In corso", tone: .accent, showsDot: true)
                    CDSTag("Pubblicato", tone: .success, showsDot: true)
                    CDSTag("In ritardo", tone: .danger)
                }

                HStack(spacing: CDSSpacing.space8) {
                    CDSChip("Cliente A", onRemove: {})
                    CDSChip("Questa settimana", isSelected: true, onRemove: {})
                    CDSChip("Piccolo", size: .sm)
                    CDSAvatar(initials: "MR", name: "Mario Rossi")
                    CDSAvatar(initials: "AB", size: 40)
                    CDSFeatureIcon(systemImage: "bolt", tone: .accent)
                    CDSFeatureIcon(systemImage: "checkmark.seal", tone: .success, size: .lg)
                }

                HStack(alignment: .top, spacing: CDSSpacing.space16) {
                    CDSKpiCard("Ore registrate", value: "312 h", delta: "+12%", trend: .up,
                               caption: "rispetto alla settimana scorsa", data: [2, 8, 6, 16, 14, 24, 28])
                    CDSKpiCard("Margine medio", value: "34%", delta: "-8%", trend: .down,
                               caption: "rispetto alla settimana scorsa", data: [28, 24, 26, 16, 18, 8, 4])
                }

                CDSBarChart(
                    [
                        CDSBarDatum("Lun", primary: 6, secondary: 2),
                        CDSBarDatum("Mar", primary: 7, secondary: 1),
                        CDSBarDatum("Mer", primary: 5, secondary: 3),
                        CDSBarDatum("Gio", primary: 8, secondary: 0),
                        CDSBarDatum("Ven", primary: 4, secondary: 2),
                    ],
                    primaryName: "Fatturabili",
                    secondaryName: "Interne",
                    title: "Ore per giorno",
                    subtitle: "Ultima settimana"
                )
                .cdsCard()

                CDSAlert("Sincronizzazione completata", message: "Tutti i progetti sono aggiornati.", tone: .success)
                CDSAlert("Fattura in scadenza", message: "Invia il sollecito entro venerdì.", tone: .warning)
                CDSInfoNote("Le ore si arrotondano al quarto d'ora.")
                CDSInfoNote("Puoi cambiare piano in ogni momento.", tone: .accent)

                CDSCard(.raised) {
                    Text("Impostazioni")
                        .font(CDSFont.title3)
                        .foregroundStyle(palette.textHighEm)
                    CDSField("Nome progetto", help: "Visibile a tutto il team.") {
                        TextField("Es. Sito istituzionale", text: $name)
                    }
                    Toggle("Notifiche", isOn: $notifications).toggleStyle(.cds)
                    CDSSegmented("Periodo", selection: $period, segments: [
                        CDSSegment("Giorno", value: "day"),
                        CDSSegment("Settimana", value: "week"),
                        CDSSegment("Mese", value: "month"),
                    ])
                    CDSRadioGroup("Priorità", selection: $priority, options: [
                        CDSRadioOption("Bassa", value: 0),
                        CDSRadioOption("Media", value: 1),
                        CDSRadioOption("Alta", value: 2, subtitle: "Notifica subito il team"),
                    ])
                    CDSProgressBar(value: 0.64)
                    CDSProgressBar(value: 0.9, tone: .warning)
                }

                VStack(spacing: CDSSpacing.space8) {
                    CDSRadioCard("Base", value: "base", selection: $plan, description: "Fino a 3 progetti", trailing: "Gratis")
                    CDSRadioCard("Pro", value: "pro", selection: $plan, description: "Progetti illimitati", trailing: "9 €")
                }

                CDSList {
                    CDSListRow("Revisione kit grafico", subtitle: "Cliente A, scade oggi", systemImage: "info.circle", showsChevron: true) {
                        CDSTag("Oggi", tone: .warning)
                    }
                    CDSListDivider()
                    CDSListRow("Programmazione social", subtitle: "Cliente B, 16 dic", systemImage: "calendar", showsChevron: true)
                    CDSListDivider()
                    CDSListRow("Ore della settimana", systemImage: "clock", value: "32 h")
                }

                tableExample
            }
            .padding(CDSSpacing.space16)
        }
        .background(palette.surfaceSpecialL1D0)
    }

    private var tableExample: some View {
        let columns = [
            CDSTableColumn("Progetto"),
            CDSTableColumn("Stato", width: 140),
            CDSTableColumn("Ore", width: 90, isNumeric: true),
        ]
        return CDSTable {
            CDSTableHeader(columns: columns)
            CDSTableRow {
                CDSTableCell(columns[0], text: "Sito istituzionale")
                CDSTableCell(columns[1]) { CDSTag("In corso", tone: .accent, showsDot: true) }
                CDSTableCell(columns[2], text: "24,5")
            }
            CDSTableRow(isSelected: true) {
                CDSTableCell(columns[0], text: "App mobile")
                CDSTableCell(columns[1]) { CDSTag("Pubblicato", tone: .success, showsDot: true) }
                CDSTableCell(columns[2], text: "112,0")
            }
        }
    }
}

#Preview("Sistema") {
    CDSPreviewGallery()
        .cdsTheme(.system, appliesToWindow: false)
}

#Preview("Light") {
    CDSPreviewGallery()
        .cdsTheme(.light, appliesToWindow: false)
}

#Preview("Dark") {
    CDSPreviewGallery()
        .cdsTheme(.dark, appliesToWindow: false)
}

#Preview("Graphite") {
    CDSPreviewGallery()
        .cdsTheme(.graphite, appliesToWindow: false)
}

#Preview("Midnight") {
    CDSPreviewGallery()
        .cdsTheme(.midnight, appliesToWindow: false)
}

#Preview("Raggi concentrici") {
    let outer = CDSRadius.xl
    let padding = CDSSpacing.space8
    return VStack(alignment: .leading, spacing: CDSSpacing.space8) {
        RoundedRectangle(cornerRadius: concentricRadius(outer: outer, padding: padding), style: .continuous)
            .fill(CDSColor.surfaceSpecialL2D3)
            .frame(height: 120)
        Text("Card 16, padding 8, immagine \(Int(concentricRadius(outer: outer, padding: padding)))")
            .font(CDSFont.footnote)
            .foregroundStyle(CDSColor.textMedEm)
    }
    .padding(padding)
    .background(RoundedRectangle(cornerRadius: outer, style: .continuous).fill(CDSColor.surfaceSpecialL0D1))
    .cdsElevation(1, cornerRadius: outer)
    .padding(CDSSpacing.space32)
    .background(CDSColor.surfaceSpecialL1D0)
}
#endif
