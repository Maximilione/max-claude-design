# Clean Design System per Swift e SwiftUI

Questo pacchetto porta il design system in SwiftUI. Contiene token, quattro temi, tipografia Geist, raggi concentrici e i componenti principali. Non ha dipendenze esterne.

Requisiti: Swift 5.9 (Xcode 15 o successivo), iOS 16, macOS 13.

## File

| File | A cosa serve |
|---|---|
| `Package.swift` | Manifest del pacchetto `CleanDesignSystem`. |
| `scripts/generate.py` | Legge `../../tokens.json` e `../../tokens.css` e scrive `Tokens.swift`. |
| `Sources/CleanDesignSystem/Tokens.swift` | Generato. Colori dei quattro temi, spazi, raggi, controlli, ombre, movimento, stili di testo. |
| `Sources/CleanDesignSystem/Theme.swift` | `CDSTheme`, palette nell'environment, `.cdsTheme`, `.cdsElevation`, `.cdsGlass`, `CDSMotion`. |
| `Sources/CleanDesignSystem/Typography.swift` | `CDSFont`, `.cdsTextStyle`, `CDSFont.registerFonts()`. |
| `Sources/CleanDesignSystem/Shapes.swift` | Angoli continui e `concentricRadius`. |
| `Sources/CleanDesignSystem/Components.swift` | Componenti SwiftUI. |
| `Sources/CleanDesignSystem/Previews.swift` | Anteprime Xcode nei quattro temi. |
| `Sources/CleanDesignSystem/Resources/Fonts/` | Cartella per i file di Geist e Geist Mono. |
| `figma-ios-code-syntax.json` | Code syntax iOS da scrivere su ogni variabile Figma. |

## Installazione

Il pacchetto si aggiunge da percorso locale.

In Xcode: File, Add Package Dependencies, Add Local. Scegli la cartella `platforms/swift`.

In un altro pacchetto:

```swift
dependencies: [
    .package(path: "../clean-design-system/platforms/swift"),
],
targets: [
    .target(name: "MiaApp", dependencies: [
        .product(name: "CleanDesignSystem", package: "swift"),
    ]),
]
```

Il nome del pacchetto per `.product` è quello della cartella (`swift`). Se rinomini la cartella, cambia anche quel nome.

## Font

Geist e Geist Mono non sono inclusi. Hanno licenza SIL Open Font License, quindi puoi aggiungerli tu.

1. Scarica i file statici da https://vercel.com/font o da Google Fonts.
2. Copiali in `Sources/CleanDesignSystem/Resources/Fonts/`. Servono questi nomi PostScript: `Geist-Regular`, `Geist-Medium`, `Geist-SemiBold`, `Geist-Bold`, `GeistMono-Medium`.
3. Registra i font una volta all'avvio:

```swift
import CleanDesignSystem

@main
struct MiaApp: App {
    init() { CDSFont.registerFonts() }
    var body: some Scene {
        WindowGroup { ContentView().cdsTheme(.system) }
    }
}
```

Se i font sono nel bundle della tua app, usa `CDSFont.registerFonts(in: url)`.

Senza i file il pacchetto usa il font di sistema, con la stessa dimensione e lo stesso peso. Usa i file statici, non la versione variabile.

## Temi

| Tema | Schema | Uso |
|---|---|---|
| `.system` | Segue il sistema | Default. Light in chiaro, dark in scuro. |
| `.light` | Chiaro | Accento blu. |
| `.dark` | Scuro | Accento blu, testo accento più chiaro. |
| `.graphite` | Chiaro | Monocromatico, per documenti e strumenti interni. |
| `.midnight` | Scuro | Monocromatico, per presentazioni. |

```swift
ContentView()
    .cdsTheme(.midnight)
```

`.cdsTheme` mette la palette nell'environment e imposta `preferredColorScheme`. Per mostrare più temi nella stessa finestra usa `.cdsTheme(.graphite, appliesToWindow: false)`.

Nei componenti tuoi leggi la palette dall'environment. Così funzionano tutti e quattro i temi:

```swift
struct Riepilogo: View {
    @Environment(\.cdsPalette) private var palette

    var body: some View {
        Text("32 h")
            .cdsTextStyle(.title2)
            .foregroundStyle(palette.textHighEm)
            .padding(CDSSpacing.space16)
            .background(palette.surfaceSpecialL0D1)
    }
}
```

`CDSColor.textHighEm` è sempre dinamico tra light e dark. Non conosce graphite e midnight. Usalo dove il tema è sempre quello di sistema.

Light e dark si risolvono da soli. Sotto ci sono `UIColor(dynamicProvider:)` su iOS e `NSColor(name:dynamicProvider:)` su macOS.

## Nomi dei colori

Il nome Swift viene dal nome della variabile Figma. Si divide su `/`, `_` e `-`, poi si scrive in lowerCamelCase.

| Variabile Figma | Swift | Light | Dark |
|---|---|---|---|
| `text/high_em` | `CDSColor.textHighEm` | #1D1D1F | #F5F5F7 |
| `text/med_em` | `CDSColor.textMedEm` | #636366 | #AEAEB2 |
| `accent/high_em` | `CDSColor.accentHighEm` | #0071E3 | #0071E3 |
| `accent/high_em_hover` | `CDSColor.accentHighEmHover` | #0077ED | #147CE5 |
| `accent/low_em` | `CDSColor.accentLowEm` | #E3EFFC | #172C43 |
| `surface/special/l1-d0` | `CDSColor.surfaceSpecialL1D0` | #F5F5F7 | #000000 |
| `surface/special/l0-d1` | `CDSColor.surfaceSpecialL0D1` | #FFFFFF | #1C1C1E |
| `surface/s3` | `CDSColor.surfaceS3` | #DCDCE1 | vedi token |
| `surface/glass` | `CDSColor.surfaceGlass` | bianco 72% | #1D1D1F 72% |
| `success/low_em` | `CDSColor.successLowEm` | #E3F5E7 | vedi token |
| `border/focus` | `CDSColor.borderFocus` | #0071E3 | #3D9FFF |
| `chart/1` | `CDSColor.chart1` | #0071E3 | vedi token |
| `chart/grid` | `CDSColor.chartGrid` | #E8E8ED | vedi token |

La lista completa, con i valori dei quattro temi, è in `Tokens.swift`.

Altri token:

| Figma | Swift |
|---|---|
| `space/16` | `CDSSpacing.space16` |
| `radius/md` | `CDSRadius.md` |
| `radius/2xl` | `CDSRadius.xxl` (24) |
| `radius/20`, `radius/32` | `CDSRadius.r20`, `CDSRadius.r32` |
| `radius/full` | `CDSRadius.full` |
| `control/lg` | `CDSControl.lg` (44) |
| `Text/Body` | `CDSFont.body` |
| `Text/Subhead Emphasized` | `CDSFont.subheadEmphasized` |
| `Mono/Numeric` | `CDSFont.numeric` |

## Tipografia

`CDSFont` ha uno stile per ogni stile Figma: `hero`, `titleLarge`, `title1`, `title2`, `title3`, `headline`, `body`, `callout`, `subhead`, `subheadEmphasized`, `footnote`, `footnoteEmphasized`, `caption`, `numeric`.

```swift
Text("Panoramica").font(CDSFont.titleLarge)
Text("Panoramica").cdsTextStyle(.titleLarge)
```

- `.font(CDSFont.x)` scala con Dynamic Type quando Geist è registrato.
- `.cdsTextStyle(.x)` aggiunge tracking e interlinea, e scala anche con il font di sistema. Preferiscilo per i titoli.

## Componenti

```swift
Button("Crea progetto") { }.buttonStyle(.cds(.primary))
Button("Annulla") { }.buttonStyle(.cds(.secondary, size: .sm))
Button { } label: { Image(systemName: "plus") }
    .buttonStyle(.cdsIcon())
    .accessibilityLabel("Aggiungi")

CDSToggleButton("Solo attivi", systemImage: "line.3.horizontal.decrease", isOn: $soloAttivi)
CDSTag("In corso", tone: .accent, showsDot: true)
CDSChip("Cliente A", isSelected: true) { rimuovi() }
CDSAvatar(initials: "MR", name: "Mario Rossi")
CDSFeatureIcon(systemImage: "bolt", tone: .accent, size: .lg)

VStack { ... }.cdsCard(.raised)
CDSAlert("Fattura in scadenza", message: "Invia il sollecito entro venerdì.", tone: .warning)
CDSInfoNote("Le ore si arrotondano al quarto d'ora.", tone: .accent)

CDSField("Nome progetto", help: "Visibile a tutto il team.") {
    TextField("Es. Sito istituzionale", text: $nome)
}
Toggle("Notifiche", isOn: $notifiche).toggleStyle(.cds)
CDSSegmented("Periodo", selection: $periodo, segments: [
    CDSSegment("Giorno", value: 0), CDSSegment("Settimana", value: 1),
])
CDSRadioGroup("Priorità", selection: $priorita, options: [
    CDSRadioOption("Bassa", value: 0), CDSRadioOption("Alta", value: 1),
])
CDSRadioCard("Pro", value: "pro", selection: $piano, description: "Progetti illimitati", trailing: "9 €")

CDSList {
    CDSListRow("Programmazione social", subtitle: "Cliente B", systemImage: "calendar", showsChevron: true)
    CDSListDivider()
    CDSListRow("Ore della settimana", systemImage: "clock", value: "32 h")
}

CDSProgressBar(value: 0.64, tone: .success)
CDSKpiCard("Ore registrate", value: "312 h", delta: "+12%", trend: .up,
           caption: "rispetto alla settimana scorsa", data: [2, 8, 6, 16, 14, 24, 28])
CDSBarChart(dati, primaryName: "Fatturabili", secondaryName: "Interne", title: "Ore per giorno")
    .cdsCard()
```

Tabella per iPad e macOS:

```swift
let colonne = [CDSTableColumn("Progetto"), CDSTableColumn("Ore", width: 90, isNumeric: true)]
CDSTable {
    CDSTableHeader(columns: colonne)
    CDSTableRow(isSelected: true) {
        CDSTableCell(colonne[0], text: "App mobile")
        CDSTableCell(colonne[1], text: "112,0")
    }
}
```

Profondità e vetro:

```swift
menu.cdsElevation(3, cornerRadius: CDSRadius.lg)
tabBar.cdsGlass(in: Capsule())
```

- `.cdsElevation(1...6)` usa le ombre di `tokens.css`. Nei temi scuri il livello 1 diventa un anello sottile.
- `.cdsGlass()` usa un materiale di sistema con sopra `surface/glass`. Solo per barre, tab bar e popover. Con Riduci trasparenza diventa un fondo pieno.

## Raggi concentrici

Un figlio che tocca un angolo del contenitore usa `R_interno = max(0, R_esterno - P - B)`. Le regole complete sono in `raggi.md`.

```swift
let r = concentricRadius(outer: CDSRadius.xl, padding: CDSSpacing.space8)        // 8
let s = concentricRadius(outer: CDSRadius.xl, padding: 4, border: 1)            // 11, arrotondato a 8
let t = concentricRadius(outer: CDSRadius.lg, padding: 16, ownRadius: CDSRadius.md) // angoli indipendenti: 8

immagine.clipShape(.cds(r))
```

- Fuori scala il risultato scende al token inferiore, mai a quello superiore.
- Sotto 3 il risultato è 0.
- Un contenitore pillola dà un figlio pillola.
- Con `snap: false` ottieni il valore esatto della formula.

Tutte le forme usano `RoundedRectangle(cornerRadius:style: .continuous)`. È l'equivalente del Corner smoothing 60% di Figma.

## Code syntax iOS in Figma

Ogni variabile Figma può avere una code syntax per iOS. Il valore è il nome Swift di questo pacchetto:

- `text/high_em` diventa `CDSColor.textHighEm`.
- `surface/special/l1-d0` diventa `CDSColor.surfaceSpecialL1D0`.
- `space/16` diventa `CDSSpacing.space16`.
- `radius/2xl` diventa `CDSRadius.xxl`.

La mappa completa è in `figma-ios-code-syntax.json`. Così `get_design_context` e Dev Mode mostrano codice che compila con questo pacchetto.

`CDSColor.*` copre light e dark. Per graphite e midnight sostituisci `CDSColor.` con `palette.` nel codice della vista.

## Rigenerare i token

Quando cambi `tokens.json` o `tokens.css`:

```sh
cd platforms/swift
python3 scripts/generate.py
```

Lo script controlla che i quattro temi abbiano le stesse variabili. Poi riscrive `Tokens.swift` e `figma-ios-code-syntax.json`. Non modificare `Tokens.swift` a mano.

## Limiti noti

- SwiftUI non ha lo spread delle ombre. Le ombre con spread negativo sono un'approssimazione.
- SwiftUI non ha line-height. `.cdsTextStyle` lo approssima con `lineSpacing`.
- Con Swift Charts il raggio 6 delle barre si applica a tutti gli angoli del segmento in alto, non solo a quelli superiori.
- `CDSSegmented` usa il Picker di sistema: l'aspetto segue la piattaforma.
