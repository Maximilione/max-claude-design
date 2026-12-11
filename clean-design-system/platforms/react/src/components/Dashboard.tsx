import type { HTMLAttributes, ReactNode } from "react";
import { cx } from "../utils";
import type { CSSVars } from "../utils";
import { Tag } from "./Tag";
import type { Tone } from "./Tag";

/* ---------- KPI Card ---------- */

export type Trend = "up" | "down" | "flat";

export interface KpiCardProps extends HTMLAttributes<HTMLDivElement> {
  label: ReactNode;
  /** Valore già formattato, ad esempio "312 h". */
  value: ReactNode;
  /** Variazione scritta, ad esempio "+12%". */
  delta?: ReactNode;
  /** Colore della variazione. Default: success se up, danger se down, neutral se flat. */
  deltaTone?: Tone;
  /** Direzione: colora la sparkline. */
  trend?: Trend;
  /** Punti della sparkline, dal più vecchio al più recente. */
  sparkline?: number[];
  caption?: ReactNode;
}

/** Path SVG della sparkline nel riquadro 76x32 con margine 2. */
export function sparklinePath(points: number[], width = 76, height = 32, pad = 2): string {
  if (points.length === 0) return "";
  const min = Math.min(...points);
  const max = Math.max(...points);
  const span = max - min;
  const stepX = points.length > 1 ? (width - pad * 2) / (points.length - 1) : 0;
  const r = (n: number) => Math.round(n * 10) / 10;
  return points
    .map((p, i) => {
      const x = pad + i * stepX;
      const y = span === 0 ? height / 2 : height - pad - ((p - min) / span) * (height - pad * 2);
      return `${i === 0 ? "M" : "L"}${r(x)} ${r(y)}`;
    })
    .join(" ");
}

const trendTone: Record<Trend, Tone> = { up: "success", down: "danger", flat: "neutral" };

/** KPI: etichetta, valore, variazione scritta, sparkline e didascalia. */
export function KpiCard({
  label,
  value,
  delta,
  deltaTone,
  trend = "flat",
  sparkline,
  caption,
  className,
  ...rest
}: KpiCardProps) {
  return (
    <div className={cx("ui-card", "ui-kpi", trend !== "flat" && `ui-kpi--${trend}`, className)} {...rest}>
      <span className="label">{label}</span>
      <div className="row">
        <span className="value">{value}</span>
        {delta != null ? <Tag tone={deltaTone ?? trendTone[trend]}>{delta}</Tag> : null}
        {sparkline && sparkline.length > 1 ? (
          <svg className="spark" viewBox="0 0 76 32" aria-hidden="true" focusable="false">
            <path d={sparklinePath(sparkline)} />
          </svg>
        ) : null}
      </div>
      {caption != null ? <span className="caption">{caption}</span> : null}
    </div>
  );
}

/* ---------- Bar Chart ---------- */

export interface BarDatum {
  label: string;
  /** Serie principale (chart-1). */
  a: number;
  /** Serie impilata opzionale (chart-2). */
  b?: number;
}

export interface BarChartProps extends Omit<HTMLAttributes<HTMLDivElement>, "title"> {
  data: BarDatum[];
  /** Fondo scala. Default: il totale più alto arrotondato. */
  max?: number;
  title?: ReactNode;
  subtitle?: ReactNode;
  /** Nomi delle serie per la legenda: [a, b]. */
  legend?: [string] | [string, string];
  /** Descrizione per i lettori di schermo. Default: generata dai dati. */
  ariaLabel?: string;
  /** Unità per la descrizione automatica, ad esempio "ore". */
  unit?: string;
  /** false: niente card intorno. Default: true. */
  card?: boolean;
}

function niceMax(n: number): number {
  if (n <= 0) return 1;
  const mag = Math.pow(10, Math.floor(Math.log10(n)));
  const steps = [1, 2, 2.5, 5, 10];
  for (const s of steps) if (s * mag >= n) return s * mag;
  return 10 * mag;
}

const fmt = (n: number) => String(Math.round(n * 10) / 10).replace(".", ",");

/** Grafico a barre impilate chart-1 e chart-2, griglia chart-grid. */
export function BarChart({
  data,
  max,
  title,
  subtitle,
  legend,
  ariaLabel,
  unit = "",
  card = true,
  className,
  ...rest
}: BarChartProps) {
  const totals = data.map((d) => d.a + (d.b ?? 0));
  const top = max ?? niceMax(Math.max(0, ...totals));
  const pct = (n: number) => `${Math.max(0, Math.min(100, (n / top) * 100))}%`;
  const best = totals.length ? totals.indexOf(Math.max(...totals)) : -1;
  const auto =
    best >= 0
      ? `${typeof title === "string" ? `${title}: ` : ""}${data
          .map((d, i) => `${d.label} ${fmt(totals[i]!)}${unit ? ` ${unit}` : ""}`)
          .join(", ")}. Valore più alto: ${data[best]!.label}.`
      : "Nessun dato";
  const plotStyle: CSSVars = { "--cols": data.length };
  const hasHead = title != null || subtitle != null || legend != null;
  return (
    <div className={cx(card && "ui-card", "ui-chart", className)} {...rest}>
      {hasHead ? (
        <div className="head">
          <div className="titles">
            {title != null ? <div className="t-headline">{title}</div> : null}
            {subtitle != null ? <div className="t-footnote ui-secondary">{subtitle}</div> : null}
          </div>
          {legend ? (
            <div className="legend">
              <span>
                <i style={{ background: "var(--chart-1)" }} />
                {legend[0]}
              </span>
              {legend[1] ? (
                <span>
                  <i style={{ background: "var(--chart-2)" }} />
                  {legend[1]}
                </span>
              ) : null}
            </div>
          ) : null}
        </div>
      ) : null}
      <div className="plot" role="img" aria-label={ariaLabel ?? auto} style={plotStyle}>
        <div className="ticks" aria-hidden="true">
          <span>{fmt(top)}</span>
          <span>{fmt(top / 2)}</span>
          <span>0</span>
        </div>
        {data.map((d, i) => (
          <div className="col" key={`${d.label}-${i}`} aria-hidden="true">
            <i className="bar a" style={{ height: pct(d.a) }} />
            {d.b ? <i className="bar b" style={{ height: pct(d.b) }} /> : null}
            <span>{d.label}</span>
          </div>
        ))}
      </div>
    </div>
  );
}
