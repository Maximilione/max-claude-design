import { forwardRef } from "react";
import type { HTMLAttributes, ReactNode, Ref } from "react";
import { cx } from "../utils";

export interface CardProps extends Omit<HTMLAttributes<HTMLElement>, "title"> {
  /** Card staccata con ombra elevation-1 invece del bordo. */
  raised?: boolean;
  eyebrow?: ReactNode;
  title?: ReactNode;
  /** Livello del titolo. Default: h3. */
  titleAs?: "h2" | "h3" | "h4";
  /** Testo secondario sotto il titolo. */
  body?: ReactNode;
  /** Bottoni in fondo alla card. */
  actions?: ReactNode;
  as?: "div" | "article" | "section";
}

/** Card raggio 16, padding 20. Mai card dentro card. */
export const Card = forwardRef<HTMLElement, CardProps>(function Card(
  { raised = false, eyebrow, title, titleAs: TitleTag = "h3", body, actions, as = "div", className, children, ...rest },
  ref,
) {
  const Comp = as as "div";
  return (
    <Comp ref={ref as Ref<HTMLDivElement>} className={cx("ui-card", raised && "ui-card--raised", className)} {...rest}>
      {eyebrow != null ? <span className="eyebrow">{eyebrow}</span> : null}
      {title != null ? <TitleTag className="title">{title}</TitleTag> : null}
      {body != null ? <p className="body">{body}</p> : null}
      {children}
      {actions != null ? (
        <div style={{ paddingTop: "var(--space-8)", display: "flex", gap: "var(--space-8)", flexWrap: "wrap" }}>{actions}</div>
      ) : null}
    </Comp>
  );
});

export interface StatProps extends HTMLAttributes<HTMLDivElement> {
  value: ReactNode;
  label: ReactNode;
}

/** Numero chiave con etichetta. */
export const Stat = forwardRef<HTMLDivElement, StatProps>(function Stat({ value, label, ...rest }, ref) {
  return (
    <div ref={ref} {...rest}>
      <div className="ui-stat-value">{value}</div>
      <div className="ui-stat-label">{label}</div>
    </div>
  );
});
