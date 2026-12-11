import { useState } from "react";
import "../src/styles.css";
import "./demo.css";
import {
  Alert,
  Avatar,
  BarChart,
  Button,
  ButtonGroup,
  Card,
  Chip,
  DatePicker,
  IconButton,
  InfoNote,
  KpiCard,
  Link,
  List,
  ListRow,
  Modal,
  Navbar,
  Pagination,
  ProgressBar,
  RadioGroup,
  SearchField,
  SegmentedControl,
  SidebarItem,
  TabBar,
  Table,
  TableCellMain,
  TableCellText,
  Tag,
  TextField,
  ThemeProvider,
  Toast,
  ToggleButton,
  ToggleField,
  CheckboxField,
  Toggle,
  Tooltip,
  useTheme,
} from "../src";
import type { DateRange, TableColumn, TableSort, Theme, Tone } from "../src";

/* Dati di esempio */

interface Project {
  id: string;
  initials: string;
  name: string;
  client: string;
  area: string;
  tone: Tone;
  status: string;
  hours: number;
  progress: number;
  progressTone?: "success" | "warning" | "danger";
}

const projects: Project[] = [
  { id: "p1", initials: "SA", name: "Revisione kit grafico", client: "Studio Alfa", area: "Branding", tone: "accent", status: "In corso", hours: 24, progress: 60 },
  { id: "p2", initials: "SB", name: "Campagna social di dicembre", client: "Studio Beta", area: "Social", tone: "indigo", status: "In revisione", hours: 12, progress: 75 },
  { id: "p3", initials: "CG", name: "Sito istituzionale", client: "Comune Gamma", area: "Web", tone: "danger", status: "In ritardo", hours: 86, progress: 25, progressTone: "danger" },
  { id: "p4", initials: "DE", name: "App eventi", client: "Delta srl", area: "Mobile", tone: "success", status: "Completato", hours: 140, progress: 100, progressTone: "success" },
  { id: "p5", initials: "IN", name: "Report mensile", client: "Interno", area: "Analisi", tone: "warning", status: "In attesa", hours: 6, progress: 10, progressTone: "warning" },
];

const columns: TableColumn<Project>[] = [
  {
    key: "name",
    header: "Progetto",
    sortable: true,
    render: (p) => <TableCellMain leading={<Avatar>{p.initials}</Avatar>} title={p.name} subtitle="Responsabile: MF" />,
  },
  { key: "client", header: "Cliente", hideOnMobile: true, render: (p) => <TableCellText title={p.client} subtitle={p.area} /> },
  { key: "status", header: "Stato", render: (p) => <Tag tone={p.tone} dot>{p.status}</Tag> },
  { key: "hours", header: "Ore", align: "right", hideOnMobile: true, sortable: true },
  {
    key: "progress",
    header: "Avanzamento",
    hideOnMobile: true,
    render: (p) => <ProgressBar value={p.progress} tone={p.progressTone} label={`Avanzamento ${p.name}`} />,
  },
];

const hoursPerDay = [
  { label: "L", a: 5, b: 2 },
  { label: "M", a: 6, b: 1.5 },
  { label: "M", a: 4.5, b: 3 },
  { label: "G", a: 7, b: 1 },
  { label: "V", a: 6.5, b: 2 },
  { label: "S", a: 0.5 },
  { label: "D", a: 0 },
];

const themeOptions: { value: Theme; label: string }[] = [
  { value: "light", label: "Light" },
  { value: "dark", label: "Dark" },
  { value: "graphite", label: "Graphite" },
  { value: "midnight", label: "Midnight" },
];

function ThemeSwitch() {
  const { resolvedTheme, setTheme } = useTheme();
  return <SegmentedControl label="Tema" options={themeOptions} value={resolvedTheme} onChange={setTheme} />;
}

function sortProjects(rows: Project[], sort: TableSort): Project[] {
  const dir = sort.direction === "ascending" ? 1 : -1;
  return [...rows].sort((a, b) => {
    const x = a[sort.key as keyof Project];
    const y = b[sort.key as keyof Project];
    if (typeof x === "number" && typeof y === "number") return (x - y) * dir;
    return String(x).localeCompare(String(y), "it") * dir;
  });
}

function Dashboard() {
  const [selected, setSelected] = useState<string[]>(["p2"]);
  const [sort, setSort] = useState<TableSort>({ key: "name", direction: "ascending" });
  const [page, setPage] = useState(1);
  const [view, setView] = useState<"table" | "board">("table");
  const [onlyActive, setOnlyActive] = useState(true);
  const [filters, setFilters] = useState(["Cliente: Studio Alfa", "Responsabile: MF"]);
  const [range, setRange] = useState<DateRange>({ start: new Date(2026, 11, 15), end: new Date(2026, 11, 19) });
  const [plan, setPlan] = useState("base");
  const [frequency, setFrequency] = useState("weekly");
  const [modalOpen, setModalOpen] = useState(false);
  const [toast, setToast] = useState<string | null>(null);

  const today = new Date(2026, 11, 11);
  const holidays = (d: Date) => d.getMonth() === 11 && (d.getDate() === 25 || d.getDate() === 26);

  return (
    <>
      <Navbar brand="Workspace">
        <SearchField wrapperClassName="demo-navsearch" placeholder="Cerca" />
        <Avatar name="Massimo Ferri" />
      </Navbar>

      <div className="demo-app">
        <nav className="demo-side" aria-label="Sezioni">
          <SidebarItem icon="grid" current>Panoramica</SidebarItem>
          <SidebarItem icon="folder">Progetti</SidebarItem>
          <SidebarItem icon="user">Clienti</SidebarItem>
          <SidebarItem icon="chart">Report</SidebarItem>
          <SidebarItem icon="gear">Impostazioni</SidebarItem>
        </nav>

        <main className="demo-main">
          <div className="demo-head">
            <div className="demo-titles">
              <h1 className="t-title-lg">Panoramica</h1>
              <div className="t-subhead ui-secondary">Settimana 50 · 8-14 dicembre</div>
            </div>
            <ThemeSwitch />
          </div>
          <div className="demo-sample">Dati di esempio</div>

          <section className="demo-stats" aria-label="Riepilogo">
            <KpiCard label="Ore registrate" value="312 h" delta="+12%" trend="up" sparkline={[2, 8, 6, 16, 14, 24, 28]} caption="rispetto alla settimana scorsa" />
            <KpiCard label="Margine medio" value="34%" delta="−8%" trend="down" sparkline={[26, 22, 24, 14, 16, 8, 4]} caption="rispetto alla settimana scorsa" />
            <KpiCard label="Progetti attivi" value="12" delta="0%" sparkline={[14, 16, 13, 15, 14, 16, 15]} caption="stabile" />
            <KpiCard label="Task in ritardo" value="3" delta="+1" deltaTone="warning" caption="da ieri" />
          </section>

          <section className="demo-row">
            <div className="demo-stack">
              <h2 className="t-title-3">Da fare oggi</h2>
              <List>
                <ListRow href="#" leading="info" title="Revisione kit grafico" subtitle="Cliente A · scade oggi" trailing={<Tag tone="warning">Oggi</Tag>} />
                <ListRow href="#" leading="info" title="Programmazione social" subtitle="Cliente B · 16 dic" />
                <ListRow leading="info" title="Report mensile" subtitle="Interno" trailing="3 h" />
                <ListRow leading="info" title="Promemoria scadenze" subtitle="Notifica alle 9:00" trailing={<Toggle label="Promemoria scadenze" defaultChecked />} />
              </List>
            </div>
            <div className="demo-stack">
              <h2 className="t-title-3">Avvisi</h2>
              <Alert tone="warning" title="Due task in ritardo">
                Riassegna o sposta la scadenza prima di venerdì.
              </Alert>
              <Card
                raised
                as="article"
                eyebrow="Report"
                title="Chiusura di novembre"
                body="Ore, costi e avanzamento per cliente, pronti da inviare."
                actions={
                  <>
                    <Button size="sm">Apri</Button>
                    <Button size="sm" variant="plain" onClick={() => setToast("Link copiato")}>Condividi</Button>
                  </>
                }
              >
                <Link href="#" arrow>Tutti i report</Link>
              </Card>
            </div>
          </section>

          <Table
            title="Progetti"
            count={42}
            columns={columns}
            rows={sortProjects(projects, sort)}
            getRowLabel={(p) => p.name}
            selectable
            selectedKeys={selected}
            onSelectionChange={setSelected}
            sort={sort}
            onSortChange={setSort}
            toolbarStart={
              <ButtonGroup
                variant="attached"
                size="sm"
                label="Vista"
                items={[
                  { value: "table", label: "Tabella" },
                  { value: "board", label: "Board" },
                ]}
                value={view}
                onChange={setView}
              />
            }
            toolbarEnd={
              <>
                <ToggleButton size="sm" icon={onlyActive ? "check" : undefined} pressed={onlyActive} onPressedChange={setOnlyActive}>
                  Attivi
                </ToggleButton>
                <ToggleButton size="sm">In ritardo</ToggleButton>
                <SearchField size="md" label="Cerca progetti" placeholder="Cerca progetti" wrapperStyle={{ width: 220 }} />
                <Button variant="primary" size="sm" icon="plus" onClick={() => setModalOpen(true)}>
                  Nuovo progetto
                </Button>
              </>
            }
            filters={filters.map((f) => (
              <Chip key={f} size="sm" selected={f.startsWith("Cliente")} removeLabel={`Rimuovi filtro ${f}`} onRemove={() => setFilters(filters.filter((x) => x !== f))}>
                {f}
              </Chip>
            ))}
            rowActions={(p) => (
              <Tooltip content="Altre azioni">
                <IconButton label={`Azioni per ${p.name}`} icon="ellipsis" size="sm" />
              </Tooltip>
            )}
            footer={<Pagination page={page} pageCount={9} onChange={setPage} summary={`${(page - 1) * 5 + 1}-${page * 5} di 42 progetti`} />}
          />

          <section className="demo-row">
            <BarChart
              title="Ore per giorno"
              subtitle="Settimana 50 · totale 41 h"
              legend={["Fatturabili", "Interne"]}
              data={hoursPerDay}
              max={10}
              unit="ore"
            />
            <div className="demo-stack">
              <h2 className="t-title-3">Periodo del report</h2>
              <DatePicker
                mode="range"
                today={today}
                value={range}
                onChange={setRange}
                isDateDisabled={holidays}
                onCancel={() => setRange({ start: null, end: null })}
                onApply={() => setToast("Periodo applicato")}
                applyVariant="secondary"
              />
            </div>
          </section>

          <section className="demo-row">
            <div className="demo-stack">
              <h2 className="t-title-3">Notifiche</h2>
              <Card>
                <ToggleField label="Promemoria scadenze" description="Ogni mattina alle 9:00." defaultChecked />
                <ToggleField label="Riepilogo settimanale" description="Il lunedì, via email." />
                <ToggleField label="Avvisi in tempo reale" description="Disponibile con il piano Team." size="sm" disabled />
                <CheckboxField label="Includi i task archiviati" description="Compaiono in fondo al report." defaultChecked />
                <InfoNote style={{ marginTop: "var(--space-8)" }}>Le notifiche seguono il fuso orario del tuo account.</InfoNote>
              </Card>
            </div>
            <div className="demo-stack">
              <h2 className="t-title-3">Piano</h2>
              <RadioGroup
                legend="Piano"
                hideLegend
                variant="card"
                value={plan}
                onChange={setPlan}
                options={[
                  { value: "base", label: "Base", description: "Fino a 5 progetti attivi.", meta: "€ 19" },
                  { value: "team", label: "Team", description: "Progetti illimitati, 10 persone.", meta: "€ 49" },
                ]}
              />
              <RadioGroup
                legend="Frequenza del report"
                value={frequency}
                onChange={setFrequency}
                options={[
                  { value: "weekly", label: "Settimanale", description: "Ogni lunedì alle 9:00." },
                  { value: "monthly", label: "Mensile", description: "Il primo giorno del mese." },
                  { value: "daily", label: "Giornaliero", description: "Solo con il piano Team.", disabled: true },
                ]}
              />
            </div>
          </section>
        </main>
      </div>

      <TabBar
        className="demo-mobile-only"
        current="today"
        items={[
          { key: "today", label: "Oggi", icon: "grid", href: "#" },
          { key: "projects", label: "Progetti", icon: "folder", href: "#" },
          { key: "search", label: "Cerca", icon: "search", href: "#" },
          { key: "more", label: "Altro", icon: "gear", href: "#" },
        ]}
      />

      <Modal
        open={modalOpen}
        onClose={() => setModalOpen(false)}
        title="Nuovo progetto"
        description="Dai un nome al progetto. Potrai cambiarlo in seguito."
        actions={
          <>
            <Button variant="plain" onClick={() => setModalOpen(false)}>Annulla</Button>
            <Button
              variant="primary"
              onClick={() => {
                setModalOpen(false);
                setToast("Progetto creato");
              }}
            >
              Crea progetto
            </Button>
          </>
        }
      >
        <TextField label="Nome del progetto" placeholder="Es. Sito istituzionale" helper="Massimo 60 caratteri." maxLength={60} />
      </Modal>

      {toast ? (
        <div className="demo-toast">
          <Toast action={<IconButton label="Chiudi avviso" icon="close" size="sm" onClick={() => setToast(null)} />}>{toast}</Toast>
        </div>
      ) : null}
    </>
  );
}

export default function App() {
  return (
    <ThemeProvider>
      <Dashboard />
    </ThemeProvider>
  );
}
