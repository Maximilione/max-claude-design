import { forwardRef } from "react";
import type { AnchorHTMLAttributes, HTMLAttributes, MouseEvent, ReactNode } from "react";
import { cx, useControllableState } from "../utils";
import { Icon, renderIcon } from "./Icon";
import type { IconSource } from "./Icon";

/* ---------- Segmented Control ---------- */

export interface SegmentedOption<V extends string = string> {
  value: V;
  label: ReactNode;
  disabled?: boolean;
}

export interface SegmentedControlProps<V extends string = string>
  extends Omit<HTMLAttributes<HTMLDivElement>, "onChange" | "defaultValue"> {
  /** Nome accessibile del gruppo. */
  label: string;
  options: Array<SegmentedOption<V> | V>;
  value?: V;
  defaultValue?: V;
  onChange?: (value: V) => void;
}

const normalize = <V extends string>(o: SegmentedOption<V> | V): SegmentedOption<V> =>
  typeof o === "string" ? { value: o, label: o } : o;

/** Scelta tra 2-5 viste o modalità, a pillola. */
export function SegmentedControl<V extends string = string>({
  label,
  options,
  value,
  defaultValue,
  onChange,
  className,
  ...rest
}: SegmentedControlProps<V>) {
  const opts = options.map(normalize);
  const [current, setCurrent] = useControllableState<V | undefined>(value, defaultValue ?? opts[0]?.value, (v) => {
    if (v !== undefined) onChange?.(v);
  });
  return (
    <div role="group" aria-label={label} className={cx("ui-segmented", className)} {...rest}>
      {opts.map((o) => (
        <button
          key={o.value}
          type="button"
          disabled={o.disabled}
          aria-pressed={current === o.value}
          onClick={() => setCurrent(o.value)}
        >
          {o.label}
        </button>
      ))}
    </div>
  );
}

/* ---------- Tabs, Tab Bar ---------- */

export interface NavItem<K extends string = string> {
  key: K;
  label: ReactNode;
  href?: string;
  icon?: IconSource;
}

export interface TabsProps<K extends string = string> extends Omit<HTMLAttributes<HTMLElement>, "onChange"> {
  items: NavItem<K>[];
  /** Chiave della scheda attiva (aria-current="page"). */
  current?: K;
  /** Se presente e la voce non ha href, il click non naviga e chiama onChange. */
  onChange?: (key: K, event: MouseEvent<HTMLAnchorElement>) => void;
  label?: string;
}

function navClick<K extends string>(item: NavItem<K>, onChange?: (key: K, e: MouseEvent<HTMLAnchorElement>) => void) {
  return (e: MouseEvent<HTMLAnchorElement>) => {
    if (!onChange) return;
    if (!item.href) e.preventDefault();
    onChange(item.key, e);
  };
}

/** Schede per le viste di una pagina. */
export function Tabs<K extends string = string>({ items, current, onChange, label = "Viste", className, ...rest }: TabsProps<K>) {
  return (
    <nav aria-label={label} className={cx("ui-tabs", className)} {...rest}>
      {items.map((item) => (
        <a
          key={item.key}
          href={item.href ?? "#"}
          aria-current={item.key === current ? "page" : undefined}
          onClick={navClick(item, onChange)}
        >
          {item.label}
        </a>
      ))}
    </nav>
  );
}

export interface TabBarProps<K extends string = string> extends TabsProps<K> {}

/** Mobile: pillola in vetro fluttuante con 3-5 schede. */
export function TabBar<K extends string = string>({ items, current, onChange, label = "Sezioni", className, ...rest }: TabBarProps<K>) {
  return (
    <nav aria-label={label} className={cx("ui-tabbar", className)} {...rest}>
      {items.map((item) => (
        <a
          key={item.key}
          href={item.href ?? "#"}
          aria-current={item.key === current ? "page" : undefined}
          onClick={navClick(item, onChange)}
        >
          {renderIcon(item.icon)}
          {item.label}
        </a>
      ))}
    </nav>
  );
}

/* ---------- Sidebar Item ---------- */

export interface SidebarItemProps extends AnchorHTMLAttributes<HTMLAnchorElement> {
  icon?: IconSource;
  /** Voce della pagina corrente. */
  current?: boolean;
}

/** Voce della barra laterale. */
export const SidebarItem = forwardRef<HTMLAnchorElement, SidebarItemProps>(function SidebarItem(
  { icon, current = false, className, children, href = "#", ...rest },
  ref,
) {
  return (
    <a
      ref={ref}
      href={href}
      aria-current={current ? "page" : undefined}
      className={cx("ui-side-item", className)}
      {...rest}
    >
      {renderIcon(icon)}
      {children}
    </a>
  );
});

/* ---------- Navigation Bar ---------- */

export interface NavbarProps extends HTMLAttributes<HTMLElement> {
  brand?: ReactNode;
}

/** Barra superiore in vetro, alta 56, fissa in alto. */
export const Navbar = forwardRef<HTMLElement, NavbarProps>(function Navbar({ brand, className, children, ...rest }, ref) {
  return (
    <header ref={ref} className={cx("ui-navbar", className)} {...rest}>
      {brand != null ? <span className="brand">{brand}</span> : null}
      {children}
    </header>
  );
});

/* ---------- Link ---------- */

export interface LinkProps extends AnchorHTMLAttributes<HTMLAnchorElement> {
  /** Mostra la freccia dopo il testo. */
  arrow?: boolean;
  /** Apre in una nuova scheda con rel sicuro e freccia. */
  external?: boolean;
}

/** Link accento, sottolineato in hover. */
export const Link = forwardRef<HTMLAnchorElement, LinkProps>(function Link(
  { arrow = false, external = false, className, children, target, rel, ...rest },
  ref,
) {
  return (
    <a
      ref={ref}
      className={cx("ui-link", className)}
      target={external ? target ?? "_blank" : target}
      rel={external ? rel ?? "noopener noreferrer" : rel}
      {...rest}
    >
      {children}
      {arrow || external ? <Icon name="arrow-right" /> : null}
      {external ? <span className="ui-sr-only"> (si apre in una nuova scheda)</span> : null}
    </a>
  );
});

/* ---------- Mobile Header ---------- */

export interface MobileHeaderProps extends Omit<HTMLAttributes<HTMLElement>, "title"> {
  title: ReactNode;
  /** large: titolo grande in cima alla pagina. inline: barra in vetro dopo lo scroll. */
  variant?: "large" | "inline";
  /** A sinistra, di solito il bottone indietro. */
  leading?: ReactNode;
  /** A destra, azioni brevi. */
  trailing?: ReactNode;
}

/** Intestazione delle schermate mobile. */
export const MobileHeader = forwardRef<HTMLElement, MobileHeaderProps>(function MobileHeader(
  { title, variant = "large", leading, trailing, className, ...rest },
  ref,
) {
  const inline = variant === "inline";
  return (
    <header ref={ref} className={cx("ui-mheader", inline && "ui-mheader--inline", className)} {...rest}>
      <div className="nav">
        {leading}
        <span className="center">{inline ? title : null}</span>
        {trailing}
      </div>
      {inline ? null : <h1 className="large">{title}</h1>}
    </header>
  );
});
