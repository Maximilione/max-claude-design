# Clean Design System per React

Componenti React e TypeScript del Clean Design System. Ogni componente rende le classi `ui-*` di `components.css`. Nessuna dipendenza a runtime oltre a React 18 o superiore.

## Installazione

Due strade:

1. Copia la cartella `react` nel progetto e importa da `./react/src`.
2. Usala come pacchetto del workspace: aggiungi `"@max/clean-design-system-react": "workspace:*"` alle dipendenze e importa da `@max/clean-design-system-react`.

Il pacchetto è distribuito come sorgente TypeScript. Serve un bundler che compili TSX e CSS (Vite, Next.js, esbuild).

## Stili

Importa gli stili una sola volta, alla radice dell'app:

```tsx
import "@max/clean-design-system-react/styles.css";
// oppure, se hai copiato la cartella: import "./react/src/styles.css";
```

`src/styles.css` importa `styles/tokens.css`, `styles/components.css` e `styles/react.css`. I primi due sono copie dei file della skill: se cambiano lì, ricopiali qui. `react.css` aggiunge solo il posizionamento del tooltip, `.ui-sr-only` e l'intestazione ordinabile della tabella.

Se TypeScript segnala gli import di CSS, aggiungi un file `.d.ts` con `declare module "*.css";`.

## Tema

```tsx
import { ThemeProvider, useTheme } from "@max/clean-design-system-react";

<ThemeProvider defaultTheme="system">
  <App />
</ThemeProvider>;

const { theme, resolvedTheme, setTheme } = useTheme();
setTheme("graphite"); // light, dark, graphite, midnight o system
```

`ThemeProvider` mette `data-theme` su `<html>`. Con `system` toglie l'attributo e la pagina segue il sistema. La scelta resta in `localStorage` (chiave `cds-theme`, `storageKey={null}` per non salvarla). Non mettere un selettore di tema nelle app per altri, salvo richiesta.

## Componenti

Tutti accettano `className` e le props native dell'elemento. Dove ha senso inoltrano il `ref`. Le icone si passano per nome (`"search"`) o come nodo React.

### Bottoni

```tsx
<Button variant="primary" icon="plus">Crea progetto</Button>
<Button size="sm">Apri</Button>
<IconButton label="Altre azioni" icon="ellipsis" size="sm" />
<ToggleButton size="sm" defaultPressed>Attivi</ToggleButton>
<ButtonGroup variant="attached" size="sm" label="Vista"
  items={[{ value: "table", label: "Tabella" }, { value: "board", label: "Board" }]}
  value={view} onChange={setView} />
<ButtonGroup><Button variant="plain">Annulla</Button><Button variant="primary">Salva</Button></ButtonGroup>
```

### Etichette e identità

```tsx
<Tag tone="success" dot>Completato</Tag>
<Chip size="sm" selected onRemove={() => remove(id)} removeLabel="Rimuovi filtro cliente">Cliente: Studio Alfa</Chip>
<Avatar name="Mario Rossi" size={40} />
<FeatureIcon icon="chart" tone="accent" size="lg" />
<Icon name="info" title="Informazioni" />
<Stat value="41 h" label="Ore della settimana" />
```

Icone disponibili: info, search, chevron-right, chevron-left, chevron-down, check, close, plus, arrow-right, alert, ellipsis, grid, folder, user, chart, gear.

### Controlli

```tsx
<Toggle label="Promemoria" checked={on} onCheckedChange={setOn} />
<Checkbox aria-label="Seleziona tutti" checked={all} indeterminate={some} onChange={toggleAll} />
<Radio name="piano" value="base" />
<ToggleField label="Riepilogo settimanale" description="Il lunedì, via email." defaultChecked />
<CheckboxField label="Includi i task archiviati" description="Compaiono in fondo al report." />
<ChoiceField label="Etichetta" description="Descrizione" control={<Toggle />} trailing />
<RadioGroup legend="Frequenza del report" value={freq} onChange={setFreq}
  options={[{ value: "w", label: "Settimanale" }, { value: "m", label: "Mensile", disabled: true }]} />
<RadioGroup legend="Piano" hideLegend variant="card" value={plan} onChange={setPlan}
  options={[{ value: "base", label: "Base", description: "Fino a 5 progetti.", meta: "€ 19" }]} />
<RadioCard name="piano" value="team" title="Team" description="10 persone." meta="€ 49" />
```

### Campi

```tsx
<TextField label="Nome del progetto" helper="Massimo 60 caratteri." />
<TextField label="Email" error="Scrivi un indirizzo valido, ad esempio nome@dominio.it" />
<SearchField size="md" label="Cerca progetti" placeholder="Cerca progetti" />
```

In `TextField` e `SearchField` le props vanno all'input. Il contenitore si regola con `fieldClassName` o `wrapperClassName`.

### Navigazione

```tsx
<Navbar brand="Workspace"><Avatar name="Mario Rossi" /></Navbar>
<SidebarItem icon="grid" href="/" current>Panoramica</SidebarItem>
<SegmentedControl label="Periodo" options={["Giorno", "Settimana", "Mese"]} defaultValue="Settimana" />
<Tabs current="attivi" items={[{ key: "attivi", label: "Attivi", href: "?t=attivi" }, { key: "archivio", label: "Archivio", href: "?t=archivio" }]} />
<Link href="/report" arrow>Tutti i report</Link>
<Link href="https://figma.com" external>Apri in Figma</Link>
<TabBar current="oggi" items={[{ key: "oggi", label: "Oggi", icon: "grid", href: "/" }]} />
<MobileHeader title="Progetti" variant="large" trailing={<IconButton label="Nuovo progetto" icon="plus" />} />
```

### Liste e card

```tsx
<List>
  <ListRow href="/task/1" leading="info" title="Revisione kit grafico" subtitle="Scade oggi" trailing={<Tag tone="warning">Oggi</Tag>} />
  <ListRow leading="info" title="Report mensile" trailing="3 h" />
</List>
<Card raised eyebrow="Report" title="Chiusura di novembre" body="Pronti da inviare."
  actions={<Button size="sm">Apri</Button>} />
```

### Messaggi e overlay

```tsx
<Alert tone="warning" title="Due task in ritardo">Riassegna o sposta la scadenza.</Alert>
<InfoNote tone="accent">Le notifiche seguono il tuo fuso orario.</InfoNote>
<Toast>Progetto creato</Toast>
<Tooltip content="Altre azioni"><IconButton label="Altre azioni" icon="ellipsis" /></Tooltip>
<Modal open={open} onClose={() => setOpen(false)} title="Elimina progetto"
  description="L'operazione non si può annullare."
  actions={<><Button variant="plain" onClick={() => setOpen(false)}>Annulla</Button><Button variant="destructive">Elimina progetto</Button></>} />
```

`Modal` usa un portal su `document.body`, porta il focus sul primo elemento, lo tiene dentro con Tab e si chiude con Escape o con un click sullo sfondo.

### Tabella

```tsx
const columns: TableColumn<Progetto>[] = [
  { key: "nome", header: "Progetto", sortable: true,
    render: (p) => <TableCellMain leading={<Avatar name={p.nome} />} title={p.nome} subtitle={p.cliente} /> },
  { key: "stato", header: "Stato", render: (p) => <Tag tone={p.tono} dot>{p.stato}</Tag> },
  { key: "ore", header: "Ore", align: "right", hideOnMobile: true },
  { key: "avanzamento", header: "Avanzamento", hideOnMobile: true, render: (p) => <ProgressBar value={p.avanzamento} /> },
];

<Table title="Progetti" count={42} columns={columns} rows={rows}
  getRowLabel={(p) => p.nome}
  selectable selectedKeys={sel} onSelectionChange={setSel}
  sort={sort} onSortChange={setSort}
  toolbarEnd={<Button variant="primary" size="sm">Nuovo progetto</Button>}
  footer={<Pagination page={page} pageCount={9} onChange={setPage} summary="1-5 di 42 progetti" />} />
```

La chiave di riga è `row.id` o `getRowKey`. L'ordinamento dei dati resta a te: la tabella mostra `aria-sort` e la freccia.

### Date picker

```tsx
<DatePicker value={data} onChange={setData} />
<DatePicker mode="range" value={periodo} onChange={setPeriodo}
  isDateDisabled={(d) => d.getDay() === 0}
  onCancel={chiudi} onApply={applica} />
```

Settimana dal lunedì, mesi e giorni in italiano, oggi evidenziato. Frecce, Home, End, PageUp e PageDown spostano il focus tra i giorni.

### Dashboard

```tsx
<KpiCard label="Ore registrate" value="312 h" delta="+12%" trend="up"
  sparkline={[2, 8, 6, 16, 14, 24, 28]} caption="rispetto alla settimana scorsa" />
<BarChart title="Ore per giorno" legend={["Fatturabili", "Interne"]} unit="ore" max={10}
  data={[{ label: "L", a: 5, b: 2 }, { label: "M", a: 6, b: 1.5 }]} />
```

`BarChart` ha `role="img"` e una descrizione generata dai dati. Passa `ariaLabel` per scriverla tu.

## Regole

- Un solo bottone `primary` per vista. Nei footer il primario sta a destra.
- Testi in italiano, frasi brevi. Bottoni con verbo: "Crea progetto", non "Nuovo".
- Niente colori esadecimali inline. Usa i token: `style={{ color: "var(--text-med-em)" }}`.
- Target touch di almeno 44 px su mobile. Ogni IconButton ha `label`.
- Il colore non basta mai da solo: ogni stato ha testo o icona.
- Mai card dentro card.
- Raggi annidati: R esterno = R interno + padding + bordo. Regole complete in `reference/raggi.md` della skill.

## Demo

`demo/App.tsx` ricostruisce la schermata Panoramica di `example.html`: KPI, lista, tabella con selezione e filtri, grafico, date picker, impostazioni e radio card. Per vederla con Vite: `npx vite demo`.

## Verifica

```sh
npm install
npx tsc --noEmit -p .
node scripts/smoke.mjs
```

Lo smoke test compila la demo con esbuild, la rende con `renderToString` e controlla che l'HTML contenga tabella, date picker, KPI e grafico.
