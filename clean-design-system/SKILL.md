---
name: clean-design-system
description: Design system personale in stile Apple, neutro e con quattro temi, condiviso tra Claude Code, Claude e Figma. Usa SEMPRE questa skill prima di creare o ristilizzare pagine HTML, app web, dashboard, componenti React o CSS, schermate o componenti in Figma, mockup, slide, documenti, PDF, grafici, email HTML o grafiche social senza un brand assegnato.
---

# Clean Design System

Un solo stile per tutto quello che esce, da Claude Code, da Claude e da Figma. Ispirato alle Human Interface Guidelines di Apple: superfici chiare e quiete, accento blu, bottoni a pillola, gerarchia data da peso e dimensione. Non appartiene a nessun brand.

La fonte di verità è il file Figma "Clean Design System". Il CSS di questa skill ne è lo specchio: stessi nomi, stessi valori.

Leggi questo file per intero prima di scrivere CSS, scegliere colori o font, impaginare o lavorare in Figma.

## Quando si applica

- Ogni output visivo senza un brand indicato.
- Se l'utente indica un brand (un cliente, un'azienda, un altro design system): vince quel brand per colori, font e logo. Da qui tieni il metodo: gerarchia, spazi, contrasti, controllo finale.
- Nei tipi di artifact di Claude (Slides, Docs, Design, Sheets, Dashboard): applica colori, font, raggi e tono dentro i limiti del tipo.

## File

- Figma: https://www.figma.com/design/MRBGmYjtBQ1SakMNC7Bjz2. Pagine: Cover, Start here, Styles & Foundations, poi i gruppi Base Components (Icons, Buttons, Tags Avatars & Stats, Lists, Tables), Inputs (Input fields Segmented & Tabs, Toggle & Checkbox, Radio, Date Picker), Utility (Cards Alerts & Overlays, Links & Info Notes, Navigation bars), Mobile (Mobile Navigation, con due schermate di esempio), Components (Dashboard), Example.
- `reference/raggi.md`: regole complete dei raggi concentrici.
- `tokens.css`: tutte le variabili, quattro temi, stili di testo `.t-*`. Copialo intero in ogni output HTML.
- `components.css`: componenti `ui-*`, uno per ogni componente Figma.
- `reference/tokens.json`: gli stessi valori per Python, Office e qualsiasi altro linguaggio.
- `platforms/`: integrazioni pronte. `tailwind/` (tema v4 e preset v3), `react/` (48 componenti TypeScript), `swift/` (Swift Package SwiftUI), `kotlin/` (modulo Jetpack Compose). Ognuna ha un README.
- `reference/example.html`: la schermata "Panoramica" in HTML con quasi tutti i componenti (KPI, liste, tabella con filtri, grafico, date picker, impostazioni, radio card, tab bar sotto i 760 px). Parti da qui per ogni interfaccia.
- `NOTICE.md`: fonti e licenze.

## Principi

1. Scopo. Ogni schermata fa una cosa. Se un elemento non serve, toglilo.
2. Il contenuto prima della cornice. Interfaccia grigia e quieta, il colore lo portano stati, dati e l'unica azione principale.
3. Familiarità. Barra in alto, barra laterale a sinistra, schede per le viste, un solo bottone primario.
4. Gerarchia con peso e dimensione, non con il colore.
5. Profondità minima. Superfici piatte su scala 0-5. Ombra e vetro solo per ciò che galleggia.
6. Accessibile di default. Ogni testo almeno 4.5:1, target touch 44 px, colore mai da solo.
7. Cura. Griglia da 4, raggi concentrici, numeri tabellari, testi corti.

## Temi

Quattro modi nella collezione Figma "Color", quattro valori di `data-theme` nel CSS:

| Tema | Uso | Accento |
|---|---|---|
| light | Default | Blu #0071E3 |
| dark | Segue il sistema in scuro | Blu #0071E3, testo accento #3D9FFF |
| graphite | Chiaro monocromatico, per documenti e strumenti interni | Inchiostro #1D1D1F |
| midnight | Scuro monocromatico, per presentazioni e schermi proiettati | Bianco #F5F5F7 con testo nero |

Senza `data-theme` la pagina segue il tema del sistema (light o dark). Non mettere un selettore di tema nelle app per altri, salvo richiesta.

## Colori (token a enfasi)

Lo schema dei nomi segue tre livelli di enfasi, uguale in Figma (collezione Color) e in CSS (nome con / e _ sostituiti da -):

- high_em: pieno, massima evidenza (bottone primario, toggle attivo, barra piena).
- med_em: testo e icone (testo secondario, link, testo di stato).
- low_em: fondo tenue o dettaglio decorativo (fondo di un tag, bordo leggero).

| Figma | CSS | Light | Dark | Uso |
|---|---|---|---|---|
| surface/s0 ... s5 | --surface-s0 ... s5 | da #FFFFFF a #AEAEB2 | da #000000 a #636366 | Scala dei livelli |
| surface/special/l1-d0 | --surface-special-l1-d0 | #F5F5F7 | #000000 | Fondo pagina |
| surface/special/l0-d1 | --surface-special-l0-d1 | #FFFFFF | #1C1C1E | Card, liste, tabelle |
| surface/special/l0-d2 | --surface-special-l0-d2 | #FFFFFF | #2C2C2E | Modali, toast, menu |
| surface/special/l2-d3 | --surface-special-l2-d3 | #E8E8ED | #3A3A3C | Bottone secondario, campo, track |
| surface/special/l3-d4 | --surface-special-l3-d4 | #DCDCE1 | #48484A | Hover dei riempimenti, toggle spento |
| surface/glass | --surface-glass | bianco 72% | #1D1D1F 72% | Barre in vetro |
| text/high_em | --text-high-em | #1D1D1F | #F5F5F7 | Testo principale |
| text/med_em | --text-med-em | #636366 | #AEAEB2 | Metadati, etichette, segnaposto |
| text/low_em | --text-low-em | #A1A1A6 | #636366 | Solo decorativo |
| text/on_accent | --text-on-accent | #FFFFFF | #FFFFFF | Testo sopra accent/high_em |
| text/inverse | --text-inverse | #FFFFFF | #1D1D1F | Testo su fondo inchiostro (tooltip) |
| accent/high_em | --accent-high-em | #0071E3 | #0071E3 | Bottone primario, selezione |
| accent/med_em | --accent-med-em | #0066CC | #3D9FFF | Link, testo e icone accento |
| accent/low_em | --accent-low-em | #E3EFFC | #172C43 | Riga selezionata, radio card, toggle button premuto |
| border/low_em, med_em, high_em | --border-low-em ... | #D2D2D7, #A1A1A6, #1D1D1F | #38383A, #636366, #F5F5F7 | Separatori, controlli, enfasi |
| border/focus | --border-focus | #0071E3 | #3D9FFF | Anello di focus |

"special/lX-dY" significa: livello X della scala in chiaro, livello Y in scuro. Serve per le superfici che cambiano posizione tra i due temi (la pagina è grigia in chiaro e nera in scuro).

Stati: success, warning, danger, info, indigo, ognuno con high_em (pieno), med_em (testo, sopra 4.5:1 sul proprio fondo) e low_em (fondo tenue). Esempio: `--danger-high-em`, `--danger-med-em`, `--danger-low-em`.

Grafici: `--chart-1` blu, `--chart-2` indaco, `--chart-3` teal, `--chart-4` verde, `--chart-5` arancio, `--chart-6` rosa, `--chart-grid`.

Regole:
- Usa sempre i token, mai hex sparsi.
- Un solo elemento accent/high_em forte per vista: il bottone primario o la selezione.
- Ogni stato colorato ha anche testo o icona.
- Nessun gradiente decorativo, niente neon.

## Tipografia

- Font: Geist per tutto, Geist Mono per numeri e codice (Google Fonts). Fallback: font di sistema Apple. In Figma famiglia e peso sono legati alle variabili `font/display`, `font/body`, `font/mono` e `font/weight/*` della collezione Typography: cambiando la variabile cambia il font in tutto il file.
- File Office (.pptx, .docx, .xlsx): Geist se installato, altrimenti Arial; numeri in Consolas.

| Stile Figma | Classe CSS | Dimensione / interlinea | Peso |
|---|---|---|---|
| Display/Hero | .t-hero | 56/60, -3% | 600 |
| Title/Large | .t-title-lg | 34/41, -2% | 700 |
| Title/1 | .t-title-1 | 28/34 | 600 |
| Title/2 | .t-title-2 | 22/28 | 600 |
| Title/3 | .t-title-3 | 20/25 | 600 |
| Text/Headline | .t-headline | 17/22 | 600 |
| Text/Body | .t-body | 17/24 | 400 |
| Text/Callout | .t-callout | 16/21 | 400 |
| Text/Subhead | .t-subhead | 15/20 | 400 |
| Text/Subhead Emphasized | .t-subhead-e | 15/20 | 500 |
| Text/Footnote | .t-footnote | 13/18 | 400 |
| Text/Footnote Emphasized | .t-footnote-e | 13/18 | 500 |
| Text/Caption | .t-caption | 12/16 | 500 |
| Mono/Numeric | .t-numeric | 15/20 mono | 500 |

Un solo Title/Large per pagina. Testo minimo 12 px. Maiuscolo solo a inizio frase, anche nei titoli e nei bottoni.

Scale derivate: slide 1920x1080 con titolo 64/72 700, corpo 28/38, didascalie 20; documenti A4 con titolo 24 pt, H2 16 pt, corpo 10.5 pt; social 1080x1350 con titolo 80 a 96, corpo 36.

## Spazi, raggi, dimensioni

- Spazi (`--space-*`): 2, 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80. Nient'altro.
- Raggi: none 0, xs 4 (checkbox, tag, tooltip), sm 6 (badge, chip), md 8 (input, voci di menu, bottoni rettangolari), lg 12 (alert, card interne, menu, radio card), xl 16 (card, tabelle, modali, popover), 2xl 24 (hero, sezioni), full (pillole, avatar, switch). 20 e 32 esistono solo come risultato di un calcolo.
- Concentricità: R esterno = R interno + padding + bordo, solo per i figli che toccano un angolo del genitore. Se il padding è maggiore o uguale al raggio, gli angoli sono indipendenti. Regole complete, tabella delle coppie esatte, arrotondamento, pillole, CSS e Figma in `reference/raggi.md`: leggilo prima di annidare contenitori.
- Corner smoothing 60% in Figma su tutti i raggi tra 4 e 32. In CSS solo `border-radius` con i token: non usare `corner-shape: squircle`, perché dimezza la curva visibile (un 16 sembra un 8) e i contenitori sembrano squadrati accanto a bottoni e chip. In SwiftUI usa `style: .continuous`, che è l'equivalente esatto di Figma.
- Controlli: 28 (compatto), 36 (standard desktop), 44 (touch e campi).
- Layout: barra superiore 56, barra laterale 244, padding contenuto 32 su desktop e 16 su mobile, gap 16 tra card, 24 tra sezioni.
- Larghezza: app, dashboard, strumenti e pannelli occupano tutta la larghezza disponibile. Il contenitore principale (`main`) non ha `max-width`: solo padding. Le colonne si dividono lo spazio con `minmax(0, 1fr)` o rapporti in `fr` (per esempio `2fr 1fr`), mai con larghezze fisse in px tranne la barra laterale. Card, campi, textarea e tabelle dentro una colonna hanno `width: 100%`.
- Eccezioni alla larghezza piena: testo lungo da leggere (articoli, documenti, email) con `max-width: 72ch`; landing page e siti con un contenitore da 1200 centrato. Un `max-width` va sempre con `margin-inline: auto`: senza, a destra resta una fascia vuota.

## Profondità

- Elevation/1 (`--elevation-1`): card staccate. 2: hover. 3: toast, menu. 4: modali. 5 e 6: pannelli molto staccati e finestre sopra altre finestre.
- surface/glass + Material/Glass (`--glass-blur`): solo barra superiore, tab bar, popover. Mai su card o dietro testo di contenuto.
- In scuro le ombre basse diventano un bordo sottile: già gestito nei token.

## Componenti

Stessi nomi in Figma e in `components.css`. In Figma ogni famiglia ha la sua pagina (vedi sotto).

| Figma | CSS | Note |
|---|---|---|
| Button (Style, Size, State) | .ui-btn --primary/--secondary/--plain/--destructive, --sm/--lg | Pillola. Un solo Primary per vista |
| Icon Button | .ui-btn.ui-icon-btn | Nome accessibile obbligatorio |
| Toggle Button (Size, Pressed) | .ui-toggle-btn[aria-pressed] | Filtri e opzioni che restano premute |
| Tag (Tone) | .ui-tag--accent/success/warning/danger/indigo | Dot per gli stati di flusso |
| Avatar (Size), Stat | .ui-avatar, .ui-stat-value/-label | |
| Toggle (Size, State, On) | .ui-toggle, --sm, :disabled | Medium 51x31, Small 38x24, verde quando attivo |
| Toggle Field (Layout) | .ui-choice (--trailing) + .ui-toggle | Trailing nelle impostazioni, Leading nei moduli |
| Checkbox (Value, State), Checkbox Field | .ui-check (anche :indeterminate), .ui-choice | Indeterminate in testa alle tabelle |
| Radio (Size, State, Selected), Radio Field, Radio Group | .ui-radio, --sm, .ui-choice, .ui-radio-group (--row) | Gruppo di 2-5 opzioni con legend |
| Radio Card (Selected) | .ui-radio-card | Scelte importanti: piani, modalità |
| Text Field (State) | .ui-field, .ui-input | Alto 44, focus con bordo accento |
| Segmented Control, Tab | .ui-segmented, .ui-tabs | |
| List Row (Trailing), Sidebar Item | .ui-list > .ui-row, .ui-side-item | |
| Table, Table Row, Table Cell, Table Header Cell | .ui-table (barra, table, paginazione) | Righe 56, intestazione 40 su l1-d0, numeri in mono a destra, riga selezionata accent/low_em |
| Progress Bar (Tone, Value) | .ui-progress (--value) | Alta 6 |
| Page Item, Pagination | .ui-page, .ui-pagination | |
| Card, Alert, Toast, Tooltip, Modal | .ui-card, .ui-alert--*, .ui-toast, .ui-tooltip, .ui-modal | Mai card dentro card |
| Navigation Bar | .ui-navbar | Vetro, fissa in alto |
| Button Group (Type, Count) | .ui-btn-group, --attached | Spaced: footer con primario a destra. Attached: viste alternative, raggio md solo agli estremi |
| Chip (Size, Selected) | .ui-chip, --sm, [aria-selected], .remove | Filtri applicati o valori scelti, eliminabili |
| Feature Icon (Size, Tone) | .ui-feature-icon--*, --lg | Icona in riquadro tinto: elenchi di funzioni, stati vuoti |
| Date Picker, Day (State) | .ui-datepicker, .ui-day (.today, .in-range, [aria-selected]) | Settimana dal lunedì, intervalli con fondo accent/low_em |
| Link (Size, State) | .ui-link | Accento, sottolineato in hover, freccia per link esterni |
| Info Note (Tone) | .ui-note, --accent | Nota breve in moduli e card, più discreta di Alert |
| Tab Bar, Tab Bar Item | .ui-tabbar | Mobile: pillola in vetro fluttuante, 3-5 schede |
| Mobile Header (Title) | .ui-mheader, --inline | Large in cima alla pagina, Inline in vetro dopo lo scroll |
| KPI Card (Trend) | .ui-card.ui-kpi --up/--down | Valore, variazione scritta e sparkline |
| Bar Chart Card | .ui-card.ui-chart | Barre impilate chart/1 e chart/2, griglia chart/grid |
| Icon/* | .ui-icon | Tratto 1.75, griglia 24 |

Icone: componenti Icon/* in Figma; nel codice Lucide o SVG con lo stesso tratto. Niente emoji, niente icone piene.

## Grafici

- Serie in ordine chart-1 ... chart-6. Una sola serie: chart-1, con il valore da evidenziare in chart-5.
- Griglia orizzontale sottile in `--chart-grid`, niente bordo, niente 3D, niente ombre.
- Etichette 12 px `--text-med-em`, numeri in Geist Mono tabellare. Barre con raggio 6 solo in alto.

## Movimento

Pannelli e sheet 350 ms con `--ease` (cubic-bezier(0.32, 0.72, 0, 1)). Hover e pressione 150 ms. Pressione dei bottoni: scala 0.97. Niente loop decorativi. Rispetta `prefers-reduced-motion` e `prefers-reduced-transparency`.

## Testi

Italiano, frasi brevi. Bottoni con verbo ("Crea progetto", "Esporta dati"). Un'azione tiene lo stesso nome in tutto il flusso. Gli errori dicono cosa fare, senza scuse. Date brevi ("16 dic"), ore con "h" ("32 h").

## Lavorare in Figma con Claude (MCP di Figma)

1. Apri una sessione sul file del design system o sul file di lavoro, poi cerca gli asset con `search_design_system` (componenti, variabili, stili) prima di disegnare qualsiasi cosa. Le regole d'uso sono anche nella pagina Start here.
2. Componi solo con istanze dei componenti delle pagine ↪ del file. Imposta testi e varianti tramite le proprietà (Label, Title, Style, Size, Tone), non staccare le istanze.
3. Lega ogni colore a una variabile della collezione Color, ogni spazio e raggio alla collezione Dimension, ogni testo a uno stile di testo. Nessun valore scritto a mano.
4. Per un tema, imposta il modo della collezione Color sul frame (Light, Dark, Graphite, Midnight). Non duplicare i colori.
5. Se serve un componente nuovo: crealo nella pagina della sua famiglia (una pagina per famiglia, sotto il separatore del gruppo) con variabili e proprietà, poi aggiungi la classe CSS in `components.css` e una riga nella tabella qui sopra.
5b. Raggi: lega i raggi alle variabili radius/*, calcola gli annidamenti con `reference/raggi.md`, imposta Corner smoothing 60%.
5c. Istanze annidate esposte (toggle nei Toggle Field, celle nelle Table Row): cambia le loro proprietà dall'istanza esterna.
6. Se cambi un valore in Figma, aggiorna `tokens.css` e `tokens.json` con lo stesso nome (la code syntax WEB di ogni variabile è il nome CSS), poi rigenera i token nativi con `python3 platforms/swift/scripts/generate.py` e `python3 platforms/kotlin/scripts/generate.py`.
7. Dal Figma al codice: con `get_design_context` i colori arrivano già come `var(--...)` di questi token. Usa le classi `ui-*` invece di ricreare gli stili.

Per usarlo in altri file Figma, pubblica il file come libreria del team (Assets, Publish) e attivala nel file di lavoro.

## Per tipo di output

- HTML e artifact: un solo file, `tokens.css` e `components.css` in un `<style>`, parti da `reference/example.html`.
- Tailwind: importa `tokens.css` senza layer, poi Tailwind, poi `platforms/tailwind/theme.css` (v4) oppure usa `platforms/tailwind/preset.js` (v3). Classi: `bg-page`, `bg-surface`, `bg-elevated`, `bg-fill`, `text-ink-high/med/low`, `bg-accent`, `text-accent-text`, `bg-accent-soft`, `border-line`, `border-line-strong`, stati `bg-success-soft text-success-text`, `rounded-xl` (16), `shadow-elevation-1..6`, `text-headline`, utility `glass` e `nest`. Mai la palette di default (slate, blue-500).
- React e Next.js: usa i componenti di `platforms/react` (`Button`, `Table`, `DatePicker`, `KpiCard`, `ThemeProvider`...) e importa una volta `src/styles.css`. Non ricreare gli stili dei componenti. Serve un bundler; con TypeScript 7 aggiungi `declare module "*.css"`.
- iOS e macOS (SwiftUI): Swift Package `platforms/swift`. Colori `CDSColor.textHighEm`, spazi `CDSSpacing.space16`, raggi `CDSRadius.xl`, font `CDSFont.headline`. Nei componenti leggi `@Environment(\.cdsPalette)` e applica il tema con `.cdsTheme(.midnight)`. Forme sempre `.continuous`.
- Android (Jetpack Compose): modulo `platforms/kotlin/cds`. Avvolgi l'app in `CdsTheme(mode = CdsThemeMode.System)`, poi `CdsTheme.colors.textHighEm`, `CdsTheme.spacing.space16`, `CdsTheme.radius.xl`, `CdsTheme.typography.headline`. Usa i componenti `Cds*`.
- Nomi tra piattaforme: il nome Figma in lowerCamelCase, spezzato su `/`, `_` e `-`. `text/high_em` diventa `--text-high-em` (CSS), `CDSColor.textHighEm` (Swift), `CdsTheme.colors.textHighEm` (Kotlin). In Figma ogni variabile ha la code syntax Web, iOS e Android.
- Swift e Kotlin sono stati scritti e controllati senza compilatore: alla prima integrazione esegui una build e correggi gli eventuali errori di tipo.
- Slide: tema light o midnight, un'idea per slide, titolo in alto a sinistra con margine 96, numero chiave grande con didascalia secondaria.
- Documenti e PDF: tema graphite, testo `--text-high-em` su bianco, tabelle con righe separate da `--border-low-em`, intestazioni 500 `--text-med-em`.
- Fogli: intestazioni 500 su `--surface-special-l1-d0`, numeri a destra in mono, stati con low_em (fondo) e med_em (testo).
- Social: fondo `--surface-special-l1-d0` o tema midnight, una frase grande, margini 72, niente sotto i 24 px.
- Email HTML: 600 px, fondo `--surface-special-l1-d0`, card bianca raggio 16, un solo bottone primario.

## Da evitare

Gradienti decorativi, glassmorphism sul contenuto, ombre pesanti, bordi colorati spessi, palette di default delle librerie, più di un bottone primario per vista, testo grigio sotto 4.5:1, card dentro card, numerazioni 01/02/03 su contenuti che non sono sequenze, font diversi da Geist e Geist Mono.

## Controllo finale

1. Solo token, nessun hex fuori tabella.
2. Contrasto di ogni testo almeno 4.5:1 nei temi usati.
3. Un solo bottone primario e un solo titolo di pagina per vista.
4. Spazi sulla serie. Raggi: per ogni figlio che tocca un angolo, R esterno - padding - bordo = R interno (tolleranza 1 px); nessun raggio fuori scala.
5. Ombre e vetro solo sul livello che galleggia.
6. In Figma: nessuna istanza staccata, nessun valore non legato a variabili o stili.
7. Se puoi aprire la pagina, guardala in chiaro, in scuro, a 390 px e a 1920 px. A 1920 non deve restare una fascia vuota a destra.
