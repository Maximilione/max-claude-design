# Clean Design System per Jetpack Compose

Modulo Android `cds` con token, tema e componenti del Clean Design System.
Stessi nomi del file Figma e di `tokens.css`. Quattro temi: light, dark, graphite, midnight.

## Contenuto

```
platforms/kotlin/
  scripts/generate.py        genera Tokens.kt da ../../tokens.json (e il tracking da ../../tokens.css)
  cds/build.gradle.kts       modulo Android library, Compose attivo
  cds/src/main/kotlin/dev/max/cds/
    Tokens.kt                GENERATO: CdsColors, 4 temi, CdsSpacing, CdsRadius, CdsControl, CdsTextSpecs
    Theme.kt                 CdsTheme, CdsThemeMode, CompositionLocal, mappa su Material 3, CdsMotion
    Typography.kt            CdsTypography, Geist da res/font con fallback
    Shapes.kt                CdsShapes, toCdsShape(), concentricRadius()
    CdsIcons.kt              icone minime a tratto 1.75 (stile Lucide)
    Components.kt            tutti i componenti
    Previews.kt              anteprime light, dark, graphite, midnight
```

## Setup

1. Copia la cartella `cds` nel tuo progetto (per esempio in `cds/`).
2. In `settings.gradle.kts`:

```kotlin
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositories {
        google()
        mavenCentral()
    }
}
include(":app", ":cds")
// Se lasci il modulo dentro questo repository:
// project(":cds").projectDir = file("percorso/platforms/kotlin/cds")
```

3. Nel `build.gradle.kts` di root dichiara i plugin:

```kotlin
plugins {
    id("com.android.application") version "8.7.3" apply false
    id("com.android.library") version "8.7.3" apply false
    id("org.jetbrains.kotlin.android") version "2.1.0" apply false
    id("org.jetbrains.kotlin.plugin.compose") version "2.1.0" apply false
}
```

4. Nell'app: `implementation(project(":cds"))`.

Requisiti: minSdk 24, compileSdk 35, Kotlin 2.x con il plugin compose, Java 17.
Dipendenze: solo AndroidX (Compose BOM 2024.12.01, cioe Compose 1.7 e Material3 1.3).

## Font Geist

1. Scarica la release di Geist (licenza OFL) da https://github.com/vercel/geist-font/releases.
2. Copia i file TTF in `cds/src/main/res/font/` (oppure in `app/src/main/res/font/`) con questi nomi:

| File originale | Nome in res/font |
|---|---|
| Geist-Regular.ttf | geist_regular.ttf |
| Geist-Medium.ttf | geist_medium.ttf |
| Geist-SemiBold.ttf | geist_semibold.ttf |
| Geist-Bold.ttf | geist_bold.ttf |
| GeistMono-Medium.ttf | geist_mono_medium.ttf |

I font sono cercati per nome a runtime. Se mancano, il modulo compila lo stesso e usa `FontFamily.Default` (e `FontFamily.Monospace` per i numeri).
Per forzare i font di sistema: `CdsTheme(useGeist = false) { ... }`.
Con `shrinkResources` attivo, se i font spariscono dalla build, aggiungi un `res/raw/keep.xml` con `tools:keep="@font/geist_*"`.

## Tema

```kotlin
setContent {
    CdsTheme {                                   // System: segue chiaro e scuro del sistema
        App()
    }
}

CdsTheme(mode = CdsThemeMode.Graphite) { ... }  // documenti e strumenti interni
CdsTheme(mode = CdsThemeMode.Midnight) { ... }  // presentazioni e schermi proiettati
```

`CdsTheme` avvolge `MaterialTheme`. Anche i componenti Material 3 usano i colori del sistema:
primary = accentHighEm, background = surfaceSpecialL1D0, surface = surfaceSpecialL0D1,
outline = borderMedEm, error = dangerHighEm, e cosi via (vedi `toMaterialColorScheme`).

Accesso ai token dentro un composable:

```kotlin
val c = CdsTheme.colors
Text("Ciao", style = CdsTheme.typography.headline, color = c.textHighEm)
Box(Modifier.padding(CdsTheme.spacing.space16).background(c.surfaceSpecialL0D1, CdsShapes.xl))
val h = CdsTheme.control.lg          // 44.dp
val r = CdsTheme.radius.xl           // 16.dp
```

## Nomi

La variabile Figma si divide su `/`, `_` e `-` e diventa lowerCamelCase.

| Figma | CSS | Kotlin |
|---|---|---|
| text/high_em | --text-high-em | `CdsTheme.colors.textHighEm` |
| surface/special/l1-d0 | --surface-special-l1-d0 | `CdsTheme.colors.surfaceSpecialL1D0` |
| accent/high_em_hover | --accent-high-em-hover | `CdsTheme.colors.accentHighEmHover` |
| success/low_em | --success-low-em | `CdsTheme.colors.successLowEm` |
| surface/s3 | --surface-s3 | `CdsTheme.colors.surfaceS3` |
| surface/glass | --surface-glass | `CdsTheme.colors.surfaceGlass` |
| chart/1, chart/grid | --chart-1, --chart-grid | `CdsTheme.colors.chart1`, `chartGrid` |
| space/16 | --space-16 | `CdsTheme.spacing.space16` |
| radius/xl, radius/2xl, radius/20 | --radius-xl, --radius-2xl, --radius-20 | `CdsTheme.radius.xl`, `xxl`, `r20` |
| control/lg | --control-lg | `CdsTheme.control.lg` |
| Text/Headline | .t-headline | `CdsTheme.typography.headline` |
| Text/Subhead Emphasized | .t-subhead-e | `CdsTheme.typography.subheadEmphasized` |
| Mono/Numeric | .t-numeric | `CdsTheme.typography.numeric` |

Raggi: none, xs, sm, md, lg, xl, xxl (24), r20, r32, full.
Stili: hero, titleLarge, title1, title2, title3, headline, body, callout, subhead, subheadEmphasized, footnote, footnoteEmphasized, caption, numeric.

## Figma: code syntax Android

Nel file Figma ogni variabile Color ha come code syntax Android il nome Kotlin completo, per esempio `CdsTheme.colors.textHighEm`.
Dev Mode e `get_design_context` restituiscono quindi codice che compila con questo modulo.
Stessa regola per spazi e raggi: `CdsTheme.spacing.space16`, `CdsTheme.radius.xl`.

## Esempi

```kotlin
CdsButton("Crea progetto", onClick = { }, leadingIcon = CdsIcons.Plus)
CdsButton("Esporta", onClick = { }, style = CdsButtonStyle.Secondary, size = CdsButtonSize.Sm)
CdsIconButton(CdsIcons.Search, contentDescription = "Cerca", onClick = { })
CdsTag("Pubblicato", tone = CdsTone.Success, dot = true)

CdsCard {
    CdsCardHeader(title = "Report mensile", eyebrow = "Dicembre")
    CdsProgressBar(0.62f)
}

var email by remember { mutableStateOf("") }
CdsTextField(email, { email = it }, label = "Email", error = if (email.contains("@")) null else "Inserisci un indirizzo completo.")

var on by remember { mutableStateOf(true) }
CdsSwitchField("Notifiche", checked = on, onCheckedChange = { on = it })

CdsKpiCard("Ricavi", "48.200 €", caption = "+12% sul mese", trend = CdsTrend.Up, sparkline = listOf(3f, 4f, 6f, 7f))

CdsDatePicker(start = start, end = end, onSelectionChange = { s, e -> start = s; end = e })
```

Componenti: CdsButton, CdsIconButton, CdsToggleButton, CdsTag, CdsChip, CdsAvatar, CdsStat, CdsFeatureIcon,
CdsCard, CdsCardHeader, CdsAlert, CdsInfoNote, CdsTextField, CdsSwitch, CdsCheckbox (anche tre stati),
CdsRadio, CdsRadioGroup, CdsRadioCard, CdsChoiceField, CdsSwitchField, CdsCheckboxField, CdsRadioField,
CdsList, CdsListRow, CdsSegmented, CdsProgressBar, CdsSparkline, CdsKpiCard, CdsBarChart, CdsTabBar,
CdsTable, CdsPagination, CdsDatePicker.

## Raggi concentrici

Regola di `raggi.md`: R interno = max(0, R esterno - padding - bordo).
Il risultato scende al token piu vicino della scala, mai in su. Sotto 3 dp diventa 0.

```kotlin
val outer = CdsTheme.radius.xl                       // 16
val pad = CdsTheme.spacing.space8                    // 8
Box(Modifier.background(c.surfaceSpecialL0D1, outer.toCdsShape()).padding(pad)) {
    Box(Modifier.background(c.accentLowEm, concentricRadius(outer, pad).toCdsShape()))   // 8
}

concentricRadius(24.dp, 12.dp)          // 12.dp
concentricRadius(16.dp, 8.dp, 1.dp)     // 6.dp (7 scende a 6)
concentricRadius(9999.dp, 4.dp)         // 9999.dp: pillola dentro pillola
```

Vale solo per i figli che toccano un angolo. Se il padding e maggiore o uguale al raggio, gli angoli sono indipendenti: il figlio usa il raggio del suo componente.

## Rigenerare i token

```
cd platforms/kotlin
python3 scripts/generate.py
```

Non modificare `Tokens.kt` a mano. Cambia `tokens.json` e rilancia lo script.

## Limiti noti

- RoundedCornerShape non ha il corner smoothing 60% di Figma.
- La Tab Bar usa surface/glass senza sfocatura dello sfondo.
- Le ombre a piu strati del CSS sono approssimate con `Modifier.shadow`.
- CdsSwitch piccolo e lo Switch Material ridotto al 75%.
- CdsTable usa LazyColumn: dentro uno scroll verticale dagli `heightIn(max = ...)`.
