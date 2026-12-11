import { useEffect, useRef, useState } from "react";
import type { HTMLAttributes, KeyboardEvent } from "react";
import { cx } from "../utils";
import { Button, IconButton } from "./Button";
import type { ButtonVariant } from "./Button";

export const MESI = [
  "gennaio", "febbraio", "marzo", "aprile", "maggio", "giugno",
  "luglio", "agosto", "settembre", "ottobre", "novembre", "dicembre",
] as const;
export const GIORNI = ["lunedì", "martedì", "mercoledì", "giovedì", "venerdì", "sabato", "domenica"] as const;

export interface DateRange {
  start: Date | null;
  end: Date | null;
}

interface BaseProps extends Omit<HTMLAttributes<HTMLDivElement>, "onChange" | "defaultValue"> {
  /** Mese mostrato all'apertura. Default: il mese del valore o di oggi. */
  defaultMonth?: Date;
  /** Mese mostrato (controllato). */
  month?: Date;
  onMonthChange?: (month: Date) => void;
  /** Data di oggi, evidenziata. Default: new Date(). */
  today?: Date;
  /** true per i giorni non selezionabili. */
  isDateDisabled?: (date: Date) => boolean;
  /** Se presenti, mostra il piede con Annulla e Applica. */
  onCancel?: () => void;
  onApply?: () => void;
  cancelLabel?: string;
  applyLabel?: string;
  /** Default: primary. Usa secondary se la vista ha già un primario. */
  applyVariant?: ButtonVariant;
}

export interface SingleDatePickerProps extends BaseProps {
  mode?: "single";
  value?: Date | null;
  defaultValue?: Date | null;
  onChange?: (value: Date) => void;
}

export interface RangeDatePickerProps extends BaseProps {
  mode: "range";
  value?: DateRange;
  defaultValue?: DateRange;
  onChange?: (value: DateRange) => void;
}

export type DatePickerProps = SingleDatePickerProps | RangeDatePickerProps;

const atNoon = (y: number, m: number, d: number) => new Date(y, m, d, 12);
const strip = (d: Date) => atNoon(d.getFullYear(), d.getMonth(), d.getDate());
const keyOf = (d: Date) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
const sameDay = (a: Date | null | undefined, b: Date | null | undefined) => !!a && !!b && keyOf(a) === keyOf(b);
const addDays = (d: Date, n: number) => atNoon(d.getFullYear(), d.getMonth(), d.getDate() + n);
const firstOfMonth = (d: Date) => atNoon(d.getFullYear(), d.getMonth(), 1);
const addMonths = (d: Date, n: number) => atNoon(d.getFullYear(), d.getMonth() + n, 1);
const cap = (s: string) => s.charAt(0).toUpperCase() + s.slice(1);

/** "15 dicembre 2026" */
export function formatDateIt(d: Date): string {
  return `${d.getDate()} ${MESI[d.getMonth()]} ${d.getFullYear()}`;
}

/** Calendario mensile, settimana dal lunedì, singola data o intervallo. */
export function DatePicker(props: DatePickerProps) {
  const {
    mode = "single",
    value,
    defaultValue,
    onChange,
    defaultMonth,
    month,
    onMonthChange,
    today: todayProp,
    isDateDisabled,
    onCancel,
    onApply,
    cancelLabel = "Annulla",
    applyLabel = "Applica",
    applyVariant = "primary",
    className,
    ...rest
  } = props;
  const isRange = mode === "range";

  const [innerValue, setInnerValue] = useState<Date | DateRange | null | undefined>(defaultValue ?? null);
  const current = value !== undefined ? value : innerValue;
  const range: DateRange = isRange ? ((current as DateRange | null) ?? { start: null, end: null }) : { start: null, end: null };
  const single = isRange ? null : ((current as Date | null | undefined) ?? null);

  const today = strip(todayProp ?? new Date());
  const anchor = (isRange ? range.start : single) ?? today;
  const [innerMonth, setInnerMonth] = useState(() => firstOfMonth(defaultMonth ?? anchor));
  const shown = month ? firstOfMonth(month) : innerMonth;
  const setMonth = (m: Date) => {
    const f = firstOfMonth(m);
    if (!month) setInnerMonth(f);
    onMonthChange?.(f);
  };

  const [focusKey, setFocusKey] = useState<string | null>(null);
  const gridRef = useRef<HTMLDivElement>(null);
  const shouldFocus = useRef(false);

  useEffect(() => {
    if (!shouldFocus.current || !focusKey) return;
    shouldFocus.current = false;
    gridRef.current?.querySelector<HTMLButtonElement>(`[data-date="${focusKey}"]`)?.focus();
  }, [focusKey, shown]);

  const commit = (next: Date | DateRange) => {
    if (value === undefined) setInnerValue(next);
    (onChange as ((v: Date | DateRange) => void) | undefined)?.(next);
  };

  const select = (d: Date) => {
    if (isDateDisabled?.(d)) return;
    if (d.getMonth() !== shown.getMonth() || d.getFullYear() !== shown.getFullYear()) setMonth(d);
    if (!isRange) {
      commit(d);
      return;
    }
    const { start, end } = range;
    if (!start || end || keyOf(d) < keyOf(start)) commit({ start: d, end: null });
    else commit({ start, end: d });
  };

  // Celle: dal lunedì prima del primo del mese, settimane intere.
  const lead = (shown.getDay() + 6) % 7;
  const daysInMonth = new Date(shown.getFullYear(), shown.getMonth() + 1, 0).getDate();
  const cellCount = Math.ceil((lead + daysInMonth) / 7) * 7;
  const firstCell = addDays(shown, -lead);
  const cells = Array.from({ length: cellCount }, (_, i) => addDays(firstCell, i));

  // Data con tabindex 0 (roving): quella a fuoco, la selezionata, oggi o il primo del mese.
  const inShown = (d: Date) => d.getMonth() === shown.getMonth() && d.getFullYear() === shown.getFullYear();
  const candidates = [focusKey, single && keyOf(single), range.start && keyOf(range.start), keyOf(today)];
  const visibleKeys = new Set(cells.filter(inShown).map(keyOf));
  const tabKey = candidates.find((k): k is string => !!k && visibleKeys.has(k)) ?? keyOf(shown);

  const onKeyDown = (e: KeyboardEvent<HTMLButtonElement>, d: Date) => {
    const moves: Record<string, () => Date> = {
      ArrowLeft: () => addDays(d, -1),
      ArrowRight: () => addDays(d, 1),
      ArrowUp: () => addDays(d, -7),
      ArrowDown: () => addDays(d, 7),
      Home: () => addDays(d, -((d.getDay() + 6) % 7)),
      End: () => addDays(d, 6 - ((d.getDay() + 6) % 7)),
      PageUp: () => atNoon(d.getFullYear(), d.getMonth() - 1, Math.min(d.getDate(), 28)),
      PageDown: () => atNoon(d.getFullYear(), d.getMonth() + 1, Math.min(d.getDate(), 28)),
    };
    const move = moves[e.key];
    if (!move) return;
    e.preventDefault();
    const next = move();
    if (!inShown(next)) setMonth(next);
    shouldFocus.current = true;
    setFocusKey(keyOf(next));
  };

  const monthLabel = `${cap(MESI[shown.getMonth()]!)} ${shown.getFullYear()}`;
  const showFoot = Boolean(onCancel || onApply);

  return (
    <div className={cx("ui-datepicker", className)} {...rest}>
      <div className="head">
        <span className="month" aria-live="polite">
          {monthLabel}
        </span>
        <IconButton label="Mese precedente" icon="chevron-left" size="sm" onClick={() => setMonth(addMonths(shown, -1))} />
        <IconButton label="Mese successivo" icon="chevron-right" size="sm" onClick={() => setMonth(addMonths(shown, 1))} />
      </div>
      <div className="grid" role="group" aria-label={monthLabel} ref={gridRef}>
        {GIORNI.map((g, i) => (
          <span key={i} className="wd" aria-hidden="true">
            {g.charAt(0).toUpperCase()}
          </span>
        ))}
        {cells.map((d) => {
          const k = keyOf(d);
          const outside = !inShown(d);
          const disabled = isDateDisabled?.(d) ?? false;
          const selected = isRange ? sameDay(d, range.start) || sameDay(d, range.end) : sameDay(d, single);
          const inRange = isRange && !!range.start && !!range.end && k > keyOf(range.start) && k < keyOf(range.end) && !selected;
          const isToday = sameDay(d, today);
          return (
            <button
              key={k}
              type="button"
              data-date={k}
              className={cx("ui-day", outside && "muted", isToday && "today", inRange && "in-range")}
              tabIndex={!outside && k === tabKey ? 0 : -1}
              disabled={disabled}
              aria-selected={selected || undefined}
              aria-pressed={selected}
              aria-current={isToday ? "date" : undefined}
              aria-label={formatDateIt(d)}
              onClick={() => select(d)}
              onKeyDown={(e) => onKeyDown(e, d)}
              onFocus={() => setFocusKey(k)}
            >
              {d.getDate()}
            </button>
          );
        })}
      </div>
      {showFoot ? (
        <div className="foot">
          {onCancel ? (
            <Button variant="plain" size="sm" onClick={onCancel}>
              {cancelLabel}
            </Button>
          ) : null}
          {onApply ? (
            <Button variant={applyVariant} size="sm" onClick={onApply}>
              {applyLabel}
            </Button>
          ) : null}
        </div>
      ) : null}
    </div>
  );
}
