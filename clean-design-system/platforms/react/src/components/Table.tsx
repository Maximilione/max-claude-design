import { forwardRef } from "react";
import type { HTMLAttributes, ReactNode } from "react";
import { cx, useControllableState } from "../utils";
import type { CSSVars } from "../utils";
import { IconButton } from "./Button";
import { Checkbox } from "./Controls";
import { Tag } from "./Tag";

/* ---------- Progress Bar ---------- */

export interface ProgressBarProps extends HTMLAttributes<HTMLDivElement> {
  /** Da 0 a 100. */
  value: number;
  tone?: "accent" | "success" | "warning" | "danger";
  /** Mostra la percentuale a destra. Default: true. */
  showValue?: boolean;
  /** Nome accessibile. Default: "Avanzamento". */
  label?: string;
}

/** Barra di avanzamento alta 6 con percentuale in mono. */
export const ProgressBar = forwardRef<HTMLDivElement, ProgressBarProps>(function ProgressBar(
  { value, tone = "accent", showValue = true, label = "Avanzamento", className, ...rest },
  ref,
) {
  const v = Math.max(0, Math.min(100, Math.round(value)));
  const fill: CSSVars = { "--value": `${v}%` };
  return (
    <div
      ref={ref}
      role="progressbar"
      aria-label={label}
      aria-valuemin={0}
      aria-valuemax={100}
      aria-valuenow={v}
      className={cx("ui-progress", tone !== "accent" && `ui-progress--${tone}`, className)}
      {...rest}
    >
      <span className="bar">
        <i style={fill} />
      </span>
      {showValue ? (
        <span className="pct" aria-hidden="true">
          {v}%
        </span>
      ) : null}
    </div>
  );
});

/* ---------- Pagination ---------- */

export interface PaginationProps extends Omit<HTMLAttributes<HTMLElement>, "onChange"> {
  /** Pagina corrente, da 1. */
  page: number;
  pageCount: number;
  onChange: (page: number) => void;
  /** Testo a sinistra, ad esempio "1-5 di 42 progetti". */
  summary?: ReactNode;
  /** Pagine visibili ai lati della corrente. Default: 1. */
  siblings?: number;
  label?: string;
}

export type PageItem = number | "gap";

/** Pagine compatte: 1 … 4 5 6 … 20. */
export function pageItems(page: number, pageCount: number, siblings = 1): PageItem[] {
  if (pageCount <= 0) return [];
  const total = siblings * 2 + 5;
  if (pageCount <= total) return Array.from({ length: pageCount }, (_, i) => i + 1);
  const start = Math.max(2, Math.min(page - siblings, pageCount - 1 - siblings * 2 - 1));
  const end = Math.min(pageCount - 1, Math.max(page + siblings, 2 + siblings * 2 + 1));
  const items: PageItem[] = [1];
  if (start > 2) items.push("gap");
  for (let i = start; i <= end; i++) items.push(i);
  if (end < pageCount - 1) items.push("gap");
  items.push(pageCount);
  return items;
}

/** Paginazione per tabelle e liste lunghe. */
export function Pagination({
  page,
  pageCount,
  onChange,
  summary,
  siblings = 1,
  label = "Paginazione",
  className,
  ...rest
}: PaginationProps) {
  const go = (p: number) => {
    const next = Math.max(1, Math.min(pageCount, p));
    if (next !== page) onChange(next);
  };
  return (
    <nav aria-label={label} className={cx("ui-pagination", className)} {...rest}>
      <span className="summary">{summary}</span>
      <IconButton label="Pagina precedente" icon="chevron-left" size="sm" disabled={page <= 1} onClick={() => go(page - 1)} />
      {pageItems(page, pageCount, siblings).map((item, i) =>
        item === "gap" ? (
          <span key={`gap-${i}`} className="ui-page ui-page-gap" aria-hidden="true">
            …
          </span>
        ) : (
          <button
            key={item}
            type="button"
            className="ui-page"
            aria-label={`Pagina ${item}`}
            aria-current={item === page ? "page" : undefined}
            onClick={() => go(item)}
          >
            {item}
          </button>
        ),
      )}
      <IconButton label="Pagina successiva" icon="chevron-right" size="sm" disabled={page >= pageCount} onClick={() => go(page + 1)} />
    </nav>
  );
}

/* ---------- Table ---------- */

export type SortDirection = "ascending" | "descending";

export interface TableSort {
  key: string;
  direction: SortDirection;
}

export interface TableColumn<T> {
  key: string;
  header: ReactNode;
  /** right: numeri, in mono e allineati a destra. */
  align?: "left" | "right";
  /** Contenuto della cella. Default: row[key]. */
  render?: (row: T, index: number) => ReactNode;
  /** Nasconde la colonna sotto i 600 px. */
  hideOnMobile?: boolean;
  /** Intestazione cliccabile se la tabella ha onSortChange. */
  sortable?: boolean;
  className?: string;
}

export interface TableProps<T> extends Omit<HTMLAttributes<HTMLElement>, "title"> {
  columns: TableColumn<T>[];
  rows: T[];
  /** Chiave stabile di ogni riga. Default: row.id, poi l'indice. */
  getRowKey?: (row: T, index: number) => string;
  /** Testo per l'aria-label della checkbox di riga ("Seleziona ..."). */
  getRowLabel?: (row: T, index: number) => string;
  /** Titolo nella barra della tabella. */
  title?: ReactNode;
  /** Numero accanto al titolo, in un tag. */
  count?: ReactNode;
  /** Controlli nella barra, prima dello spazio (viste). */
  toolbarStart?: ReactNode;
  /** Controlli nella barra, a destra (filtri, ricerca, azione primaria). */
  toolbarEnd?: ReactNode;
  /** Riga sotto la barra, ad esempio i Chip dei filtri attivi. */
  filters?: ReactNode;
  /** Sotto la tabella, di solito <Pagination>. */
  footer?: ReactNode;
  selectable?: boolean;
  selectedKeys?: string[];
  defaultSelectedKeys?: string[];
  onSelectionChange?: (keys: string[]) => void;
  sort?: TableSort;
  onSortChange?: (sort: TableSort) => void;
  /** Azioni di riga nell'ultima colonna (es. IconButton con ellipsis). */
  rowActions?: (row: T, index: number) => ReactNode;
  /** Testo quando non ci sono righe. */
  emptyText?: ReactNode;
}

function defaultKey(row: unknown, index: number): string {
  if (row && typeof row === "object" && "id" in row) {
    const id = (row as { id: unknown }).id;
    if (typeof id === "string" || typeof id === "number") return String(id);
  }
  return String(index);
}

/** Tabella con barra, selezione, ordinamento e paginazione. Righe alte 56. */
export function Table<T>({
  columns,
  rows,
  getRowKey = defaultKey,
  getRowLabel,
  title,
  count,
  toolbarStart,
  toolbarEnd,
  filters,
  footer,
  selectable = false,
  selectedKeys,
  defaultSelectedKeys = [],
  onSelectionChange,
  sort,
  onSortChange,
  rowActions,
  emptyText = "Nessun risultato",
  className,
  ...rest
}: TableProps<T>) {
  const [selected, setSelected] = useControllableState(selectedKeys, defaultSelectedKeys, onSelectionChange);
  const keys = rows.map((r, i) => getRowKey(r, i));
  const selectedSet = new Set(selected);
  const nSelected = keys.filter((k) => selectedSet.has(k)).length;
  const all = keys.length > 0 && nSelected === keys.length;
  const some = nSelected > 0 && !all;
  const colCount = columns.length + (selectable ? 1 : 0) + (rowActions ? 1 : 0);

  const toggleAll = () => {
    if (all) setSelected(selected.filter((k) => !keys.includes(k)));
    else setSelected(Array.from(new Set([...selected, ...keys])));
  };
  const toggleRow = (key: string) => {
    setSelected(selectedSet.has(key) ? selected.filter((k) => k !== key) : [...selected, key]);
  };

  const hasBar = title != null || count != null || toolbarStart != null || toolbarEnd != null;

  return (
    <section className={cx("ui-table", className)} aria-label={typeof title === "string" ? title : undefined} {...rest}>
      {hasBar ? (
        <div className="ui-table-bar">
          {title != null ? <h2 className="title">{title}</h2> : null}
          {count != null ? <Tag>{count}</Tag> : null}
          {toolbarStart}
          <span className="spacer" />
          {toolbarEnd}
        </div>
      ) : null}
      {filters != null ? (
        <div style={{ display: "flex", gap: "var(--space-8)", flexWrap: "wrap", padding: "0 var(--space-20) var(--space-12)" }}>
          {filters}
        </div>
      ) : null}
      <div className="ui-table-scroll">
        <table>
          <thead>
            <tr>
              {selectable ? (
                <th className="w-check">
                  <Checkbox
                    aria-label="Seleziona tutti"
                    checked={all}
                    indeterminate={some}
                    disabled={keys.length === 0}
                    onChange={toggleAll}
                  />
                </th>
              ) : null}
              {columns.map((col) => {
                const active = sort?.key === col.key ? sort.direction : undefined;
                const arrow = active === "ascending" ? " ↑" : active === "descending" ? " ↓" : "";
                const canSort = Boolean(col.sortable && onSortChange);
                return (
                  <th
                    key={col.key}
                    scope="col"
                    aria-sort={active}
                    className={cx(col.align === "right" && "num", col.hideOnMobile && "hide-sm", col.className) || undefined}
                  >
                    {canSort ? (
                      <button
                        type="button"
                        className="sort"
                        onClick={() =>
                          onSortChange!({ key: col.key, direction: active === "ascending" ? "descending" : "ascending" })
                        }
                      >
                        {col.header}
                        {arrow ? <span aria-hidden="true">{arrow}</span> : null}
                      </button>
                    ) : (
                      <>
                        {col.header}
                        {arrow ? <span aria-hidden="true">{arrow}</span> : null}
                      </>
                    )}
                  </th>
                );
              })}
              {rowActions ? (
                <th className="w-actions">
                  <span className="ui-sr-only">Azioni</span>
                </th>
              ) : null}
            </tr>
          </thead>
          <tbody>
            {rows.length === 0 ? (
              <tr>
                <td colSpan={colCount} className="ui-secondary" style={{ textAlign: "center" }}>
                  {emptyText}
                </td>
              </tr>
            ) : (
              rows.map((row, i) => {
                const key = keys[i]!;
                const isSel = selectedSet.has(key);
                return (
                  <tr key={key} aria-selected={selectable ? isSel : undefined}>
                    {selectable ? (
                      <td className="w-check">
                        <Checkbox
                          aria-label={`Seleziona ${getRowLabel ? getRowLabel(row, i) : `riga ${i + 1}`}`}
                          checked={isSel}
                          onChange={() => toggleRow(key)}
                        />
                      </td>
                    ) : null}
                    {columns.map((col) => (
                      <td key={col.key} className={cx(col.align === "right" && "num", col.hideOnMobile && "hide-sm", col.className) || undefined}>
                        {col.render ? col.render(row, i) : ((row as Record<string, unknown>)[col.key] as ReactNode)}
                      </td>
                    ))}
                    {rowActions ? <td className="w-actions">{rowActions(row, i)}</td> : null}
                  </tr>
                );
              })
            )}
          </tbody>
        </table>
      </div>
      {footer}
    </section>
  );
}

export interface TableCellMainProps {
  /** Avatar o icona a sinistra. */
  leading?: ReactNode;
  title: ReactNode;
  subtitle?: ReactNode;
}

/** Cella principale: avatar, testo in grassetto e sottotitolo. */
export function TableCellMain({ leading, title, subtitle }: TableCellMainProps) {
  return (
    <div className="cell-main">
      {leading}
      <span className="cell-text">
        <span className="strong">{title}</span>
        {subtitle != null ? <span className="sub">{subtitle}</span> : null}
      </span>
    </div>
  );
}

/** Cella a due righe senza grassetto. */
export function TableCellText({ title, subtitle }: Omit<TableCellMainProps, "leading">) {
  return (
    <span className="cell-text">
      <span>{title}</span>
      {subtitle != null ? <span className="sub">{subtitle}</span> : null}
    </span>
  );
}
