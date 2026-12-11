import { forwardRef } from "react";
import type { ButtonHTMLAttributes, HTMLAttributes, ReactNode } from "react";
import { cx, useControllableState } from "../utils";
import { renderIcon } from "./Icon";
import type { IconSource } from "./Icon";

export type ButtonVariant = "primary" | "secondary" | "plain" | "destructive";
export type ButtonSize = "sm" | "md" | "lg";

export interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  /** Un solo primary per vista. Default: secondary. */
  variant?: ButtonVariant;
  size?: ButtonSize;
  /** Icona prima del testo. */
  icon?: IconSource;
  /** Icona dopo il testo. */
  trailingIcon?: IconSource;
}

const variantClass = (v: ButtonVariant) => (v === "secondary" ? "ui-btn--secondary" : `ui-btn--${v}`);
const sizeClass = (s: ButtonSize) => (s === "md" ? null : `ui-btn--${s}`);

/** Bottone a pillola. Testo con verbo: "Crea progetto". */
export const Button = forwardRef<HTMLButtonElement, ButtonProps>(function Button(
  { variant = "secondary", size = "md", icon, trailingIcon, type = "button", className, children, ...rest },
  ref,
) {
  return (
    <button
      ref={ref}
      type={type}
      className={cx("ui-btn", variantClass(variant), sizeClass(size), className)}
      {...rest}
    >
      {renderIcon(icon)}
      {children}
      {renderIcon(trailingIcon)}
    </button>
  );
});

export interface IconButtonProps extends Omit<ButtonHTMLAttributes<HTMLButtonElement>, "children"> {
  /** Nome accessibile obbligatorio (aria-label). */
  label: string;
  icon: IconSource;
  variant?: ButtonVariant;
  size?: ButtonSize;
}

/** Bottone quadrato con sola icona. */
export const IconButton = forwardRef<HTMLButtonElement, IconButtonProps>(function IconButton(
  { label, icon, variant = "plain", size = "md", type = "button", className, ...rest },
  ref,
) {
  return (
    <button
      ref={ref}
      type={type}
      aria-label={label}
      title={rest.title ?? label}
      className={cx("ui-btn", variantClass(variant), sizeClass(size), "ui-icon-btn", className)}
      {...rest}
    >
      {renderIcon(icon, size === "sm" ? { size: 16 } : undefined)}
    </button>
  );
});

export interface ToggleButtonProps extends Omit<ButtonHTMLAttributes<HTMLButtonElement>, "onChange"> {
  pressed?: boolean;
  defaultPressed?: boolean;
  onPressedChange?: (pressed: boolean) => void;
  size?: "sm" | "md";
  icon?: IconSource;
}

/** Filtro o opzione che resta premuta (aria-pressed). */
export const ToggleButton = forwardRef<HTMLButtonElement, ToggleButtonProps>(function ToggleButton(
  { pressed, defaultPressed = false, onPressedChange, size = "md", icon, type = "button", className, onClick, children, ...rest },
  ref,
) {
  const [on, setOn] = useControllableState(pressed, defaultPressed, onPressedChange);
  return (
    <button
      ref={ref}
      type={type}
      aria-pressed={on}
      className={cx("ui-toggle-btn", size === "sm" && "ui-toggle-btn--sm", className)}
      onClick={(e) => {
        onClick?.(e);
        if (!e.defaultPrevented) setOn(!on);
      }}
      {...rest}
    >
      {renderIcon(icon)}
      {children}
    </button>
  );
});

export interface ButtonGroupItem<V extends string = string> {
  value: V;
  label: ReactNode;
  disabled?: boolean;
}

export interface ButtonGroupProps<V extends string = string>
  extends Omit<HTMLAttributes<HTMLDivElement>, "onChange" | "defaultValue"> {
  /** spaced: bottoni distanziati (children). attached: viste alternative (items). */
  variant?: "spaced" | "attached";
  size?: "sm" | "md";
  /** Nome del gruppo per i lettori di schermo. */
  label?: string;
  items?: ButtonGroupItem<V>[];
  value?: V;
  defaultValue?: V;
  onChange?: (value: V) => void;
  children?: ReactNode;
}

/** Gruppo di bottoni. Spaced per i footer (primario a destra), attached per scegliere una vista. */
export function ButtonGroup<V extends string = string>({
  variant = "spaced",
  size = "md",
  label,
  items,
  value,
  defaultValue,
  onChange,
  className,
  children,
  ...rest
}: ButtonGroupProps<V>) {
  const [current, setCurrent] = useControllableState<V | undefined>(value, defaultValue ?? items?.[0]?.value, (v) => {
    if (v !== undefined) onChange?.(v);
  });
  const attached = variant === "attached";
  return (
    <div
      role="group"
      aria-label={label}
      className={cx("ui-btn-group", attached && "ui-btn-group--attached", attached && size === "sm" && "ui-btn-group--sm", className)}
      {...rest}
    >
      {items
        ? items.map((item) => (
            <button
              key={item.value}
              type="button"
              disabled={item.disabled}
              aria-pressed={current === item.value}
              onClick={() => setCurrent(item.value)}
            >
              {item.label}
            </button>
          ))
        : children}
    </div>
  );
}
