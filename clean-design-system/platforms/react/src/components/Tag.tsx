import { forwardRef } from "react";
import type { HTMLAttributes } from "react";
import { cx } from "../utils";
import { Icon } from "./Icon";

export type Tone = "neutral" | "accent" | "success" | "warning" | "danger" | "indigo";

export interface TagProps extends HTMLAttributes<HTMLSpanElement> {
  tone?: Tone;
  /** Pallino davanti al testo, per gli stati di flusso. */
  dot?: boolean;
}

/** Etichetta di stato. Il colore non basta: c'è sempre il testo. */
export const Tag = forwardRef<HTMLSpanElement, TagProps>(function Tag(
  { tone = "neutral", dot = false, className, children, ...rest },
  ref,
) {
  return (
    <span ref={ref} className={cx("ui-tag", tone !== "neutral" && `ui-tag--${tone}`, className)} {...rest}>
      {dot ? <span className="dot" aria-hidden="true" /> : null}
      {children}
    </span>
  );
});

export interface ChipProps extends HTMLAttributes<HTMLSpanElement> {
  size?: "sm" | "md";
  selected?: boolean;
  /** Se presente mostra il bottone per rimuovere il chip. */
  onRemove?: () => void;
  /** Nome accessibile del bottone di rimozione. Default: "Rimuovi". */
  removeLabel?: string;
}

/** Filtro applicato o valore scelto, eliminabile. */
export const Chip = forwardRef<HTMLSpanElement, ChipProps>(function Chip(
  { size = "md", selected, onRemove, removeLabel = "Rimuovi", className, children, ...rest },
  ref,
) {
  return (
    <span
      ref={ref}
      aria-selected={selected ? true : undefined}
      className={cx("ui-chip", size === "sm" && "ui-chip--sm", className)}
      {...rest}
    >
      {children}
      {onRemove ? (
        <button type="button" className="remove" aria-label={removeLabel} onClick={onRemove}>
          <Icon name="close" />
        </button>
      ) : null}
    </span>
  );
});
