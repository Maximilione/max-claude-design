import { cloneElement, forwardRef, isValidElement, useEffect, useId, useRef, useState } from "react";
import type { HTMLAttributes, ReactElement, ReactNode } from "react";
import { createPortal } from "react-dom";
import { cx } from "../utils";
import { renderIcon } from "./Icon";
import type { IconSource } from "./Icon";

/* ---------- Alert ---------- */

export type AlertTone = "info" | "success" | "warning" | "danger";

export interface AlertProps extends Omit<HTMLAttributes<HTMLDivElement>, "title"> {
  tone?: AlertTone;
  title?: ReactNode;
  /** Icona personalizzata. Default in base al tono. */
  icon?: IconSource;
}

const alertIcon: Record<AlertTone, IconSource> = { info: "info", success: "check", warning: "alert", danger: "alert" };

/** Avviso in linea con titolo e testo. Per annunciarlo subito passa role="alert". */
export const Alert = forwardRef<HTMLDivElement, AlertProps>(function Alert(
  { tone = "info", title, icon, className, children, ...rest },
  ref,
) {
  return (
    <div ref={ref} className={cx("ui-alert", tone !== "info" && `ui-alert--${tone}`, className)} {...rest}>
      {renderIcon(icon ?? alertIcon[tone])}
      <div>
        {title != null ? <div className="title">{title}</div> : null}
        {children != null ? <div className="body">{children}</div> : null}
      </div>
    </div>
  );
});

/* ---------- Info Note ---------- */

export interface InfoNoteProps extends HTMLAttributes<HTMLDivElement> {
  tone?: "neutral" | "accent";
  icon?: IconSource;
}

/** Nota breve in moduli e card, più discreta di Alert. */
export const InfoNote = forwardRef<HTMLDivElement, InfoNoteProps>(function InfoNote(
  { tone = "neutral", icon = "info", className, children, ...rest },
  ref,
) {
  return (
    <div ref={ref} className={cx("ui-note", tone === "accent" && "ui-note--accent", className)} {...rest}>
      {renderIcon(icon)}
      <span>{children}</span>
    </div>
  );
});

/* ---------- Toast ---------- */

export interface ToastProps extends HTMLAttributes<HTMLDivElement> {
  icon?: IconSource;
  /** Azione breve a destra, ad esempio <Button size="sm" variant="plain">Annulla</Button>. */
  action?: ReactNode;
}

/** Conferma temporanea a pillola. È una regione live (role="status"). */
export const Toast = forwardRef<HTMLDivElement, ToastProps>(function Toast(
  { icon = "check", action, className, children, ...rest },
  ref,
) {
  return (
    <div ref={ref} role="status" aria-live="polite" className={cx("ui-toast", className)} {...rest}>
      {renderIcon(icon)}
      <span>{children}</span>
      {action}
    </div>
  );
});

/* ---------- Tooltip ---------- */

export interface TooltipProps {
  content: ReactNode;
  /** Il trigger: un solo elemento focalizzabile. Riceve aria-describedby. */
  children: ReactElement<{ "aria-describedby"?: string }>;
  placement?: "top" | "bottom";
  className?: string;
}

/** Suggerimento breve su hover e focus. Escape lo chiude. */
export function Tooltip({ content, children, placement = "top", className }: TooltipProps) {
  const id = useId();
  const [open, setOpen] = useState(false);
  const existing = isValidElement(children) ? children.props["aria-describedby"] : undefined;
  const trigger = isValidElement(children)
    ? cloneElement(children, { "aria-describedby": cx(existing, id) })
    : children;
  return (
    <span
      className="ui-tooltip-wrap"
      onMouseEnter={() => setOpen(true)}
      onMouseLeave={() => setOpen(false)}
      onFocus={() => setOpen(true)}
      onBlur={() => setOpen(false)}
      onKeyDown={(e) => {
        if (e.key === "Escape") setOpen(false);
      }}
    >
      {trigger}
      <span role="tooltip" id={id} hidden={!open} data-placement={placement} className={cx("ui-tooltip", className)}>
        {content}
      </span>
    </span>
  );
}

/* ---------- Modal ---------- */

export interface ModalProps extends Omit<HTMLAttributes<HTMLDivElement>, "title"> {
  open: boolean;
  onClose: () => void;
  title: ReactNode;
  /** Testo sotto il titolo, collegato con aria-describedby. */
  description?: ReactNode;
  /** Bottoni in fondo, il primario a destra. */
  actions?: ReactNode;
  /** Chiude con un click sullo sfondo. Default: true. */
  closeOnScrim?: boolean;
}

const FOCUSABLE =
  'a[href], button:not([disabled]), input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])';

/** Finestra modale in un portal su document.body. Escape e click sullo sfondo chiudono. */
export function Modal({
  open,
  onClose,
  title,
  description,
  actions,
  closeOnScrim = true,
  className,
  children,
  ...rest
}: ModalProps) {
  const base = useId();
  const titleId = `${base}-title`;
  const descId = description ? `${base}-desc` : undefined;
  const panel = useRef<HTMLDivElement>(null);
  const onCloseRef = useRef(onClose);
  onCloseRef.current = onClose;
  const [mounted, setMounted] = useState(false);
  useEffect(() => setMounted(true), []);

  useEffect(() => {
    if (!open || !mounted) return;
    const previous = document.activeElement as HTMLElement | null;
    const node = panel.current;
    const first = node?.querySelector<HTMLElement>(FOCUSABLE);
    (first ?? node)?.focus();
    const overflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") {
        e.stopPropagation();
        onCloseRef.current();
        return;
      }
      if (e.key === "Tab" && node) {
        const items = Array.from(node.querySelectorAll<HTMLElement>(FOCUSABLE));
        if (items.length === 0) {
          e.preventDefault();
          return;
        }
        const firstItem = items[0]!;
        const lastItem = items[items.length - 1]!;
        if (e.shiftKey && document.activeElement === firstItem) {
          e.preventDefault();
          lastItem.focus();
        } else if (!e.shiftKey && document.activeElement === lastItem) {
          e.preventDefault();
          firstItem.focus();
        }
      }
    };
    document.addEventListener("keydown", onKey);
    return () => {
      document.removeEventListener("keydown", onKey);
      document.body.style.overflow = overflow;
      previous?.focus?.();
    };
  }, [open, mounted]);

  if (!open || !mounted || typeof document === "undefined") return null;

  return createPortal(
    <div
      className="ui-scrim"
      onMouseDown={(e) => {
        if (closeOnScrim && e.target === e.currentTarget) onClose();
      }}
    >
      <div
        ref={panel}
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        aria-describedby={descId}
        tabIndex={-1}
        className={cx("ui-modal", className)}
        {...rest}
      >
        <h2 id={titleId} className="t-title-3" style={{ margin: 0 }}>
          {title}
        </h2>
        {description != null ? (
          <p id={descId} className="t-subhead ui-secondary" style={{ margin: 0 }}>
            {description}
          </p>
        ) : null}
        {children}
        {actions != null ? <div className="actions">{actions}</div> : null}
      </div>
    </div>,
    document.body,
  );
}
