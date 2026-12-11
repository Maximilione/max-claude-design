# Clean Design System per Tailwind CSS

Questa cartella porta i token del design system dentro Tailwind. Le classi puntano alle variabili di `tokens.css`. Così i quattro temi (light, dark, graphite, midnight) funzionano senza classi in più.

## File

| File | A cosa serve |
|---|---|
| `theme.css` | Tailwind v4. Blocchi `@theme`, varianti di tema, utility `glass`, `squircle`, `nest`. |
| `preset.js` | Tailwind v3. Preset con gli stessi nomi e un plugin per utility e varianti. |
| `example/input.css` | Test minimo per v4. |
| `example/index.html` | Pagina di prova con le classi principali nei quattro temi. |

## Tailwind v4

Nel CSS principale importa tre file, in questo ordine:

```css
@import "./tokens.css";                      /* token e temi, senza layer */
@import "tailwindcss";
@import "./platforms/tailwind/theme.css";    /* mappa dei token */
```

- `tokens.css` va importato senza `layer()`. È lui a dare i valori e a cambiarli con il tema.
- `theme.css` usa `@theme inline`. Le utility scrivono direttamente `var(--token)`, quindi un `data-theme` su una sezione cambia anche le classi al suo interno.
- Raggi, font, pesi e `ease-out` hanno lo stesso nome in Tailwind e in `tokens.css`. Sono in un blocco `@theme inline reference`, così non si crea un riferimento circolare su `:root`.
- Lo spacing resta quello di Tailwind: `p-4` vale 16 px.

Prova:

```sh
cd example
npm i -D tailwindcss @tailwindcss/cli
npx @tailwindcss/cli -i input.css -o out.css
```

Poi apri `example/index.html`.

## Tailwind v3

`tailwind.config.js`:

```js
module.exports = {
  presets: [require('./preset.js')],
  content: ['./src/**/*.{html,js,jsx,ts,tsx}'],
};
```

CSS globale:

```css
@import "./tokens.css";
@tailwind base;
@tailwind components;
@tailwind utilities;
```

- Il preset usa `extend`: la scala di spacing da 4 px resta uguale.
- `preset.js` richiede `tailwindcss/plugin`. Mettilo in una cartella del progetto dove `tailwindcss` è installato.
- In v3 i colori sono `var()` semplici. I modificatori di opacità (`bg-page/50`) non funzionano. In v4 sì.

## Schema dei nomi

Nomi brevi, senza doppioni come `text-text-high`.

- `ink-*` per il testo: `text-ink-high`, `text-ink-med`, `text-ink-low`.
- `line-*` per i bordi: `border-line`, `border-line-strong`, `border-line-high`, `divide-line`.
- Superfici per ruolo: `page`, `surface`, `elevated`, `fill`, `fill-hover`.
- Accento e stati con tre gradi: pieno (`accent`, `success`), testo (`accent-text`, `success-text`), fondo tenue (`accent-soft`, `success-soft`).

Il grado corrisponde all'enfasi dei token: pieno = `high-em`, testo = `med-em`, tenue = `low-em`.

## Mappa delle classi

I colori valgono per ogni utility di colore: `bg-`, `text-`, `border-`, `ring-`, `outline-`, `divide-`, `fill-`, `stroke-`, `from-`, `decoration-`.

### Superfici

| Classe | Token | Uso |
|---|---|---|
| `bg-page` | `--surface-special-l1-d0` | Fondo pagina |
| `bg-surface` | `--surface-special-l0-d1` | Card, liste, tabelle |
| `bg-elevated` | `--surface-special-l0-d2` | Modali, toast, menu |
| `bg-fill` | `--surface-special-l2-d3` | Bottone secondario, campo, track |
| `bg-fill-hover` | `--surface-special-l3-d4` | Hover dei riempimenti, toggle spento |
| `bg-glass` | `--surface-glass` | Solo colore del vetro. Meglio la utility `glass` |
| `bg-s0` ... `bg-s5` | `--surface-s0` ... `--surface-s5` | Scala dei livelli |

### Testo

| Classe | Token | Uso |
|---|---|---|
| `text-ink-high` | `--text-high-em` | Testo principale |
| `text-ink-med` | `--text-med-em` | Metadati, etichette, segnaposto |
| `text-ink-low` | `--text-low-em` | Solo decorativo |
| `text-on-accent` | `--text-on-accent` | Testo sopra `bg-accent` |
| `text-inverse` | `--text-inverse` | Testo su fondo inchiostro (tooltip) |

### Accento, bordi, focus

| Classe | Token | Uso |
|---|---|---|
| `bg-accent` | `--accent-high-em` | Bottone primario, selezione |
| `hover:bg-accent-hover` | `--accent-high-em-hover` | Hover del primario |
| `text-accent-text` | `--accent-med-em` | Link, testo e icone accento |
| `bg-accent-soft` | `--accent-low-em` | Riga selezionata, radio card, toggle button premuto |
| `border-line` | `--border-low-em` | Separatori, bordo delle card |
| `border-line-strong` | `--border-med-em` | Bordo dei controlli |
| `border-line-high` | `--border-high-em` | Bordo di enfasi |
| `border-focus`, `outline-focus`, `ring-focus` | `--border-focus` | Anello di focus |

### Stati

Stesso schema per `success`, `warning`, `danger`, `info`, `indigo`.

| Classe | Token | Uso |
|---|---|---|
| `bg-success` | `--success-high-em` | Pieno: toggle attivo, barra di progresso |
| `text-success-text` | `--success-med-em` | Testo e icone di stato |
| `bg-success-soft` | `--success-low-em` | Fondo di tag e alert |

### Grafici

| Classe | Token | Uso |
|---|---|---|
| `bg-chart-1` ... `bg-chart-6` | `--chart-1` ... `--chart-6` | Serie, in quest'ordine |
| `border-chart-grid`, `stroke-chart-grid` | `--chart-grid` | Griglia |

### Raggi

I valori sostituiscono quelli di Tailwind. Per esempio `rounded-xl` vale 16 px, non 12.

| Classe | Token | Valore | Uso |
|---|---|---|---|
| `rounded-none` | `--radius-none` | 0 | Contenuti a filo |
| `rounded-xs` | `--radius-xs` | 4 | Checkbox, tag, tooltip |
| `rounded-sm` | `--radius-sm` | 6 | Badge, chip |
| `rounded-md` | `--radius-md` | 8 | Input, voci di menu, bottoni rettangolari |
| `rounded-lg` | `--radius-lg` | 12 | Alert, card interne, menu, radio card |
| `rounded-xl` | `--radius-xl` | 16 | Card, tabelle, modali, popover |
| `rounded-2xl` | `--radius-2xl` | 24 | Hero, sezioni |
| `rounded-20` | `--radius-20` | 20 | Solo come risultato di un calcolo |
| `rounded-32` | `--radius-32` | 32 | Solo come risultato di un calcolo |
| `rounded-full` | `--radius-full` | 9999 | Pillole, avatar, switch |

Non usare `rounded`, `rounded-3xl` e `rounded-4xl`: sono fuori scala.

### Ombre

| Classe | Token | Uso |
|---|---|---|
| `shadow-elevation-1` | `--elevation-1` | Card staccate |
| `shadow-elevation-2` | `--elevation-2` | Hover |
| `shadow-elevation-3` | `--elevation-3` | Toast, menu |
| `shadow-elevation-4` | `--elevation-4` | Modali |
| `shadow-elevation-5`, `shadow-elevation-6` | `--elevation-5`, `--elevation-6` | Pannelli molto staccati |

In scuro le ombre basse diventano un bordo sottile. Lo fa già `tokens.css`.

### Tipografia

Ogni classe imposta dimensione, interlinea, tracking e peso. Per hero e titoli aggiungi `font-display`.

| Classe | Stile Figma | Valori |
|---|---|---|
| `text-hero` | Display/Hero | 56/60, -3%, 600 |
| `text-title-lg` | Title/Large | 34/41, -2%, 700 |
| `text-title-1` | Title/1 | 28/34, 600 |
| `text-title-2` | Title/2 | 22/28, 600 |
| `text-title-3` | Title/3 | 20/25, 600 |
| `text-headline` | Text/Headline | 17/22, 600 |
| `text-body` | Text/Body | 17/24, 400 |
| `text-callout` | Text/Callout | 16/21, 400 |
| `text-subhead` | Text/Subhead | 15/20, 400 |
| `text-subhead-e` | Text/Subhead Emphasized | 15/20, 500 |
| `text-footnote` | Text/Footnote | 13/18, 400 |
| `text-footnote-e` | Text/Footnote Emphasized | 13/18, 500 |
| `text-caption` | Text/Caption | 12/16, 500 |

Mono/Numeric: `font-mono text-subhead-e tabular-nums`.

| Classe | Token |
|---|---|
| `font-sans` (default) | `--font-body` |
| `font-display` | `--font-display` |
| `font-mono` | `--font-mono` |
| `font-regular`, `font-medium`, `font-semibold`, `font-bold` | `--font-weight-*` |

### Spazi e controlli

La scala di Tailwind è già sulla griglia da 4. Usa solo questi passi:

| Classe Tailwind | 0.5 | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 10 | 12 | 16 | 20 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Token `--space-*` | 2 | 4 | 8 | 12 | 16 | 20 | 24 | 32 | 40 | 48 | 64 | 80 |

Esempio: `p-5` = 20 px, `gap-4` = 16 px. Valgono per `p-`, `m-`, `gap-`, `space-`, `inset-`.

| Classe | Token | Valore |
|---|---|---|
| `h-control-sm` (anche `w-`, `size-`, `min-h-`) | `--control-sm` | 28, compatto |
| `h-control-md` | `--control-md` | 36, standard desktop |
| `h-control-lg` | `--control-lg` | 44, touch e campi |

### Movimento

| Classe | Token | Uso |
|---|---|---|
| `transition`, `transition-colors` | `--dur-fast`, `--ease-out` | Default: 150 ms ease-out |
| `duration-fast`, `duration-base`, `duration-slow` | `--dur-fast`, `--dur-base`, `--dur-slow` | 150, 250, 350 ms |
| `ease-out` | `--ease-out` | Hover e pressione |
| `ease-panel` | `--ease` | Pannelli e sheet (350 ms) |

### Utility del design system

| Classe | Cosa fa |
|---|---|
| `glass` | Fondo `--surface-glass` e `backdrop-filter: var(--glass-blur)`. Con `prefers-reduced-transparency` diventa opaco. Solo barra superiore, tab bar, popover |
| `squircle` | `corner-shape: squircle` dentro `@supports`, come il corner smoothing 60% di Figma |
| `nest` | Genitore concentrico: raggio xl, padding 8, calcola `--nest-child-r` |
| `nest-r-*` | Raggio del genitore: `nest-r-lg`, `nest-r-2xl`, `nest-r-32` |
| `nest-p-*` | Padding del genitore: `nest-p-1` (4), `nest-p-3` (12) |
| `nest-b-*` | Bordo da sottrarre: `nest-b-1` (aggiungi anche `border`) |
| `nest-child` | Figlio all'angolo: `border-radius: var(--nest-child-r)` |

## Temi

Metti `data-theme` su `<html>` o su una sezione:

```html
<html data-theme="graphite">
<section data-theme="midnight" class="bg-page text-ink-high">...</section>
```

- Senza `data-theme` la pagina segue il sistema (light o dark).
- I colori cambiano da soli. Non servono classi diverse per tema.
- Per le eccezioni ci sono le varianti `theme-light:`, `theme-dark:`, `theme-graphite:`, `theme-midnight:`. Esempio: `theme-midnight:ring-1`.
- Le varianti guardano solo `data-theme`. Non scattano con il tema di sistema.
- Non usare `dark:` di Tailwind per i temi: segue solo il sistema e ignora `data-theme`.

## Componenti

Stessi valori delle classi `ui-*` di `components.css`.

### Bottone primario (pillola)

```html
<button class="inline-flex h-control-md items-center justify-center gap-2 rounded-full bg-accent px-4
               text-subhead-e text-on-accent transition-[background-color,transform]
               hover:bg-accent-hover active:scale-[.97] disabled:cursor-not-allowed disabled:opacity-40">
  Crea progetto
</button>
```

Piccolo: `h-control-sm px-3 gap-1 text-footnote-e`. Grande: `h-control-lg px-5 text-headline`. Un solo primario per vista.

### Bottone secondario

```html
<button class="inline-flex h-control-md items-center justify-center gap-2 rounded-full bg-fill px-4
               text-subhead-e text-accent-text transition-[background-color,transform]
               hover:bg-fill-hover active:scale-[.97]">
  Esporta dati
</button>
```

Plain: `bg-transparent hover:bg-fill`. Destructive: `bg-danger-soft text-danger-text`.

### Card

```html
<article class="grid content-start gap-2 rounded-xl border border-line bg-surface p-5 squircle">
  <p class="text-footnote-e text-ink-med">Questa settimana</p>
  <h2 class="m-0 font-display text-title-3">Ricavi</h2>
  <p class="m-0 text-subhead text-ink-med">Più 12% rispetto a novembre.</p>
</article>
```

Card staccata: `border-transparent shadow-elevation-1`. Mai card dentro card.

### Tag

```html
<span class="inline-flex items-center gap-1.5 rounded-xs bg-success-soft px-2 py-1 text-caption text-success-text">
  <span class="size-1.5 rounded-full bg-current"></span>
  Attivo
</span>
```

Neutro: `bg-fill text-ink-high`. Accento: `bg-info-soft text-info-text`. Altri toni: `warning`, `danger`, `indigo`.

### Campo di testo

```html
<label class="grid gap-1.5">
  <span class="text-footnote-e text-ink-med">Nome progetto</span>
  <input class="h-control-lg w-full rounded-md border-[1.5px] border-transparent bg-fill px-3
                text-body text-ink-high placeholder:text-ink-med squircle
                focus:border-focus focus:bg-surface focus:outline-none
                aria-[invalid=true]:border-danger-text"
         placeholder="Es. Sito vetrina">
  <span class="text-footnote text-ink-med">Massimo 40 caratteri.</span>
</label>
```

Errore: `aria-invalid="true"` sul campo, testo di aiuto con `text-danger-text`.

### Toggle

Un `button` con `role="switch"` e `aria-checked`. Il pallino è uno pseudo-elemento `after:`.

```html
<button type="button" role="switch" aria-checked="true" aria-label="Notifiche"
  class="relative h-[31px] w-[51px] shrink-0 rounded-full bg-fill-hover transition-colors duration-base
         aria-checked:bg-success
         after:absolute after:top-0.5 after:left-0.5 after:size-[27px] after:rounded-full after:bg-white
         after:shadow-[0_3px_8px_rgba(0,0,0,.15)] after:transition-transform after:duration-base after:ease-panel
         aria-checked:after:translate-x-5
         disabled:cursor-not-allowed disabled:opacity-40">
</button>
```

- Misura media 51x31, piccola 38x24 (`h-6 w-[38px] after:size-5 aria-checked:after:translate-x-3.5`).
- Spento: `fill-hover`. Acceso: `success`.
- Il pallino è bianco in tutti i temi, come in `components.css`.
- Aggiorna `aria-checked` con JavaScript al clic.

### Raggi concentrici

```html
<section class="nest nest-r-2xl nest-p-3 bg-surface shadow-elevation-2 squircle">
  <div class="nest-child bg-fill p-4 squircle">Media in alto, raggio 24 - 12 = 12</div>
</section>
```

## Regole

- Non usare la palette di default di Tailwind (`slate-*`, `gray-*`, `blue-500` ...). Solo le classi di questa pagina. Per bloccarla, attiva la modalità rigida in cima a `theme.css`.
- Niente hex sparsi o colori arbitrari come `bg-[#0071E3]`.
- Un solo elemento `bg-accent` forte per vista.
- Testo minimo 12 px (`text-caption`). Un solo `text-title-lg` per pagina.
- `glass` solo su ciò che galleggia. Mai su card o dietro testo di contenuto.
- Ogni stato colorato ha anche testo o icona.

### Raggi concentrici, in breve

- R esterno = R interno + padding + bordo. Quindi R figlio = max(0, R genitore - padding - bordo).
- Vale solo per i figli che toccano un angolo del genitore.
- Se il padding è maggiore o uguale al raggio, gli angoli sono indipendenti. Il figlio usa il raggio del suo componente.
- Il figlio non è mai più tondo del genitore.
- Contenuti a filo (padding 0): niente raggio al figlio, `overflow-clip` sul genitore.
- Se il calcolo esce dalla scala, cambia il padding. Se non puoi, arrotonda il raggio interno per difetto. Sotto 3 px usa 0.
- Coppie esatte: xl 16 con `p-2` porta a md 8; lg 12 con `p-1` porta a md 8; 2xl 24 con `p-3` porta a lg 12.
- Il bordo si sottrae sempre: xl 16 con `p-2` e `border` porta a 7, quindi usa `nest nest-b-1`.

Regole complete in `reference/raggi.md`.
