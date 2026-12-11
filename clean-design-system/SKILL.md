---
name: clean-design-system
description: Design system personale, neutro e monocromatico in stile Apple (Human Interface Guidelines), da usare per ogni output visivo che non ha gia un brand assegnato. Usa SEMPRE questa skill prima di creare o ristilizzare pagine HTML, app web, dashboard, componenti React o CSS, mockup, slide, documenti, PDF, grafici, email HTML, grafiche social. Vale in Claude Code e in Claude.
---

# Clean Design System

Un solo stile per tutto quello che esce, da Claude Code e da Claude. Neutro, monocromatico, ispirato alle Human Interface Guidelines di Apple. Non appartiene a nessun brand. La base visiva e il Planner (planner.22hbg.com, tema HBG), il metodo arriva da dickwu/apple-design-skill (MIT).

Leggi questo file per intero prima di scrivere CSS, scegliere colori o font, impaginare slide o documenti, disegnare grafici.

## Quando si applica

- Ogni output visivo senza un brand indicato: questo sistema, senza eccezioni.
- Se l'utente indica un brand (un cliente, un'azienda, un design system esistente): vince quel brand per colori, font e logo. Da qui tieni il metodo: gerarchia, spazi, contrasti, controllo finale.
- Se un tipo di artifact di Claude (Slides, Docs, Design, Sheets, Dashboard) impone il suo layout, applica qui colori, font, raggi e tono dentro i limiti del tipo.

## File della skill

- `tokens.css`: tutte le variabili. Tema chiaro e scuro automatici, piu `data-theme` per forzarli. Copialo intero in ogni output HTML. Non riscrivere i valori a mano.
- `components.css`: base e componenti con prefisso `ui-` (bottoni, campi, segmented, tab, tag, card, stat, liste, sidebar, avatar, switch, toolbar in vetro, popover, modale).
- `reference/tokens.json`: gli stessi valori per Python, pptx, docx, React Native, Figma. Ogni colore ha `light` e `dark`.
- `reference/example.html`: pagina completa di riferimento (sidebar, toolbar, board, statistiche, grafico, lista impostazioni). Parti da qui per ogni interfaccia.
- `NOTICE.md`: fonti e licenze.

## Principi

1. Scopo. Ogni schermata ha un compito. Se un elemento non serve al compito, toglilo.
2. Contenuto prima della cornice. L'interfaccia e grigia e quieta, il colore lo porta il contenuto (stati, dati, immagini).
3. Familiarita. Usa schemi noti: sidebar a sinistra, toolbar in alto, tab per le viste, bottone primario uno solo.
4. Gerarchia con peso e dimensione, non con il colore.
5. Profondita minima. Superfici piatte. Ombra e vetro solo per cio che galleggia sopra il contenuto.
6. Accessibile per default. Contrasto almeno 4.5:1 per ogni testo, target touch 44 px, niente informazioni affidate solo al colore.
7. Cura. Allineamenti sulla griglia da 4, raggi concentrici, numeri tabellari, testi corti e precisi.

## Colore

Il sistema e monocromatico. Il nero morbido `#242428` (chiaro) e il bianco morbido `#F2F2F7` (scuro) fanno da colore primario. Il colore pieno compare solo per gli stati e i grafici.

| Token | Chiaro | Scuro | Uso |
|---|---|---|---|
| page | #F5F5F7 | #111113 | Fondo pagina |
| surface | #FFFFFF | #1C1C1F | Card, pannelli, colonne |
| surface-sunken | #EEEEF1 | #111113 | Track, aree incassate |
| surface-overlay | #FFFFFF | #2C2C31 | Menu, popover, modali |
| ink | #242428 | #F2F2F7 | Testo principale, bottone primario |
| ink-subtle | #686872 | #9A9AA3 | Testo secondario, metadati, icone a riposo |
| border | #E5E5EA | #38383E | Separatori, bordo card |
| control | #EEEEF1 | #2C2C31 | Bottone secondario, campo, chip |
| border-focus | #8E8E93 | #9A9AA3 | Anello di focus |

Stati, sempre in coppia fondo tenue + testo scuro (tutte sopra 4.5:1):

| Stato | Chiaro fondo / testo | Scuro fondo / testo | Uso |
|---|---|---|---|
| success | #E2EEE5 / #3F6E53 | #223329 / #8CC9A3 | Fatto, online, ok |
| warning | #F6EBC8 / #78580F | #3A3118 / #E8C45A | Sospeso, attenzione |
| danger | #F3E0E2 / #A8424C | #3A2326 / #FF8A8D | Errore, scaduto, distruttivo |
| info | #E4EAF2 / #475F7D | #222B36 / #9DB6D3 | In corso, informazione |
| discovery | #E9E8F3 / #4F4D86 | #2A2A3D / #B4B2E8 | In revisione, novita |

Regole:
- Usa sempre i token semantici, mai hex sparsi nel codice.
- Nessun colore fuori da queste tabelle. Niente gradienti, niente neon, niente nero puro #000 su bianco puro come testo.
- Ogni stato colorato ha anche un'etichetta o un'icona.
- `--accent` di default coincide con `--ink`. Se un progetto ha bisogno di un colore di marca, cambia solo `--accent` e ricontrolla il contrasto.
- Tema: segui il tema di sistema. Nelle app per altri non aggiungere un selettore chiaro/scuro, salvo richiesta.

## Tipografia

- Font: Inter (Google Fonts), pesi 400, 500, 600, 700. Fallback al font di sistema Apple. Mono: `ui-monospace`, SF Mono, Menlo.
- Inter garantisce lo stesso aspetto su Mac, Windows, PDF e Office. Il sistema Apple sul web userebbe il font di sistema: qui vince la coerenza tra output.
- Titoli in 600 o 700 con tracking negativo (-1% a -2%). Corpo in 400. Mai pesi sotto 400 per testo piccolo.
- Numeri in tabella, statistiche, orari: `font-variant-numeric: tabular-nums`.
- Maiuscolo solo per metadati brevi (codice progetto, giorni della settimana) a 12 px con tracking +2%.

Scala UI densa (app web, dashboard, tool interni, desktop):

| Stile | Dimensione / interlinea | Peso | Uso |
|---|---|---|---|
| title-page | 34 / 40, -2% | 700 | Titolo della pagina, uno solo |
| title-xl | 24 / 28 | 600 | Titolo pannello |
| title-lg | 20 / 24 | 600 | Titolo sezione |
| title-md | 16 / 20 | 600 | Titolo card, intestazioni |
| body-lg | 16 / 24 | 400 | Testo lungo |
| body | 14 / 20 | 400 | Corpo UI |
| caption | 12 / 16 | 400 | Metadati, etichette, conteggi |

Scala contenuti e mobile (pagine di testo, landing, app touch), dalla scala iOS: Large Title 34/41, Title 1 28/34, Title 2 22/28, Title 3 20/25, Headline 17/22 semibold, Body 17/22, Callout 16/21, Subhead 15/20, Footnote 13/18, Caption 12/16. Minimo assoluto 11 px.

Scale derivate:
- Slide 1920x1080: titolo 64/72 700, sottotitolo 32/40 500, corpo 24/34, didascalia 18/24 colore ink-subtle. Numero chiave 120 700.
- Documenti A4 e PDF: titolo 24 pt 700, H2 16 pt 600, H3 12 pt 600, corpo 10.5 pt interlinea 1.5, didascalie 8.5 pt.
- Social 1080x1350 e 1080x1920: titolo 72 a 96 700, corpo 34 a 40, metadati 24.

## Spazi, raggi, dimensioni

- Griglia da 4. Serie: 2, 4, 6, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80. Nient'altro.
- Padding card 16. Gap tra card 12 o 16. Margini pagina 24 a 32 su desktop, 16 su mobile. Sezioni separate da 24 a 48.
- Raggi concentrici: raggio interno = raggio esterno meno padding.

| Raggio | Valore | Uso |
|---|---|---|
| xs | 6 | Tag, badge |
| sm | 11 | Bottoni 36, campi, voci sidebar |
| md | 15 | Bottoni 44, liste, pannelli piccoli |
| lg | 23 | Card |
| xl | 35 | Modali, sheet |
| full | 999 | Pill, segmented, avatar, switch |

- Altezze controlli: 28 (compatti), 36 (standard desktop), 44 (touch e azione principale). Su mobile ogni area cliccabile misura almeno 44x44.
- Larghezze: sidebar 220, contenuto testuale massimo 720, layout a sidebar sopra 900 px, sotto 900 una colonna.

## Superfici e profondita

- Chiaro: pagina grigio #F5F5F7, card bianche con bordo 1 px `border`, nessuna ombra.
- Scuro: pagina #111113, card #1C1C1F senza bordo, nessuna ombra.
- Ombra `--shadow-float` solo per popover, menu, modali, bottone flottante.
- Vetro (`ui-glass`, blur 24, saturazione 180%) solo per toolbar, tab bar, sidebar flottanti, popover. Mai dietro testo di contenuto, mai su card.
- Hover: lo sfondo passa al tono successivo (`surface-hover`, `control-hover`). Niente sollevamenti, niente bagliori.

## Componenti

Usa le classi di `components.css`. Le regole:
- Bottone primario: fondo `primary` (inchiostro), testo `on-primary`. Uno per vista.
- Bottone secondario: fondo `control`. Bottone plain: testo `ink-subtle`, fondo solo in hover. Distruttivo: fondo `danger-bg`, testo `danger`.
- Etichette dei bottoni: verbo + oggetto, maiuscola solo iniziale ("Crea task", "Esporta dati").
- Campi: fondo `control`, nessun bordo a riposo, bordo `border-focus` al focus. Icona di ricerca a sinistra.
- Tag di stato: fondo tenue + testo dello stesso stato, pallino opzionale per gli stati di flusso.
- Tab di vista: testo 14 medium, sottolineatura 2 px color ink sulla tab attiva.
- Segmented: track `surface-sunken`, pill attiva `surface`.
- Card di task: metadati in alto (codice progetto maiuscolo a sinistra, id a destra), titolo 14 medium su massimo 3 righe, tag, riga finale con scadenza e avatar.
- Stato vuoto: riquadro tratteggiato con una frase breve ("Nessun task").
- Liste impostazioni: righe da 44, separatori rientrati di 16, switch verde a destra.

## Icone

- Lucide (o Feather) a tratto: 16 px nella UI densa, 20 nei titoli, tratto 1.75, terminali arrotondati, colore `currentColor`.
- Colore a riposo `ink-subtle`, attive `ink`. Icone di stato con i colori `*-icon`.
- Niente emoji nell'interfaccia, niente icone piene mescolate a icone a tratto, niente loghi di terzi disegnati a mano.

## Grafici

- Serie in ordine: chart-1 (inchiostro), chart-2 blu ardesia, chart-3 verde, chart-4 indaco, chart-5 ambra, chart-6 rosso. Valori in `tokens.css` e `tokens.json`.
- Una serie sola: tutte le barre in chart-2, il valore da evidenziare in chart-1.
- Griglia orizzontale sottile in `chart-grid`, niente griglia verticale, niente bordo del grafico.
- Assi ed etichette 12 px `ink-subtle`, numeri tabellari. Barre con raggio 6 solo in alto.
- Niente 3D, niente ombre, niente torte con piu di 4 fette, niente legenda se c'e una sola serie.
- Matplotlib: sfondo `surface`, font Inter, spine nascoste tranne l'asse x, colori da `tokens.json`.

## Movimento

- UI: 150 ms `cubic-bezier(0.23, 1, 0.32, 1)`. Pannelli e sheet: 350 ms `cubic-bezier(0.32, 0.72, 0, 1)`.
- Si animano solo opacita, posizione, scala e colore di sfondo. Niente rimbalzi, niente loop decorativi.
- Rispetta `prefers-reduced-motion` e `prefers-reduced-transparency` (gia in `components.css`).

## Testi

- Italiano, maiuscola solo all'inizio della frase, anche nei titoli e nei bottoni.
- Etichette corte e concrete. Un bottone dice cosa succede. L'azione mantiene lo stesso nome in tutto il flusso ("Pubblica", poi "Pubblicato").
- Gli errori dicono cosa e successo e come rimediare, senza scuse.
- Date brevi ("11 nov", "10 dic → 16 dic"), ore con "h" ("32 h").

## Per tipo di output

- HTML e artifact: un solo file. Incolla `tokens.css` e `components.css` dentro un `<style>`, parti da `reference/example.html`. Supporta chiaro e scuro.
- App React, Next.js, Tailwind: importa `tokens.css` globale, mappa i token nel tema Tailwind (`colors.ink = 'var(--ink)'` e cosi via), non usare la palette di default di Tailwind.
- Slide (tipo Slides di Claude o .pptx): fondo `page` o `surface`, testo `ink`, un'idea per slide, titolo in alto a sinistra con margine 96, numero chiave grande in `ink` con didascalia `ink-subtle`. Tema scuro per keynote e presentazioni proiettate.
- Documenti (tipo Docs di Claude, .docx, PDF): testo `ink` su bianco, titoli Inter 700, tabelle con righe separate da `border`, intestazione tabella 9 pt 600 `ink-subtle`, nessun colore di riempimento nelle celle salvo gli stati.
- Fogli (.xlsx, Sheets): intestazioni 600 su `surface-sunken`, numeri allineati a destra, stati con le coppie fondo/testo.
- Social: fondo `page` o `#111113`, una frase grande, metadati piccoli, margini 72, nessun elemento sotto i 24 px.
- Email HTML: tabella a 600 px, fondo `page`, card bianca raggio 15, un solo bottone primario.

## Da evitare

- Gradienti, neon, glassmorphism sul contenuto, ombre pesanti, bordi colorati spessi.
- Palette di default di librerie (Tailwind, Bootstrap, Material, Chart.js).
- Piu di un bottone primario per vista.
- Testo grigio su fondo grigio sotto 4.5:1.
- Card dentro card dentro card.
- Numerazioni 01 / 02 / 03 su contenuti che non sono una sequenza.
- Font diversi da Inter e dal mono di sistema.

## Controllo finale

Prima di consegnare verifica:
1. Solo token. Nessun hex fuori dalle tabelle.
2. Contrasto di ogni testo almeno 4.5:1, in chiaro e in scuro.
3. Un solo bottone primario per vista. Un solo titolo di pagina.
4. Spazi sulla serie da 4, raggi concentrici dalla tabella.
5. Ombre e vetro solo sul livello che galleggia.
6. Stati con colore e testo o icona.
7. Se puoi aprire la pagina, guardala in chiaro, in scuro e a 390 px di larghezza.
