import { forwardRef, useEffect, useRef } from "react";
import type { ButtonHTMLAttributes, InputHTMLAttributes } from "react";
import { cx, mergeRefs, useControllableState } from "../utils";

export interface ToggleProps extends Omit<ButtonHTMLAttributes<HTMLButtonElement>, "onChange" | "value"> {
  checked?: boolean;
  defaultChecked?: boolean;
  onCheckedChange?: (checked: boolean) => void;
  size?: "sm" | "md";
  /** Nome accessibile se il toggle non ha un'etichetta collegata. */
  label?: string;
}

/** Interruttore (role="switch"). Verde quando attivo. */
export const Toggle = forwardRef<HTMLButtonElement, ToggleProps>(function Toggle(
  { checked, defaultChecked = false, onCheckedChange, size = "md", label, className, onClick, type = "button", ...rest },
  ref,
) {
  const [on, setOn] = useControllableState(checked, defaultChecked, onCheckedChange);
  return (
    <button
      ref={ref}
      type={type}
      role="switch"
      aria-checked={on}
      aria-label={label}
      className={cx("ui-toggle", size === "sm" && "ui-toggle--sm", className)}
      onClick={(e) => {
        onClick?.(e);
        if (!e.defaultPrevented) setOn(!on);
      }}
      {...rest}
    />
  );
});

export interface CheckboxProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "type"> {
  /** Stato misto, ad esempio in testa a una tabella con selezione parziale. */
  indeterminate?: boolean;
}

/** Checkbox nativo con stile ui-check. */
export const Checkbox = forwardRef<HTMLInputElement, CheckboxProps>(function Checkbox(
  { indeterminate = false, className, ...rest },
  ref,
) {
  const inner = useRef<HTMLInputElement>(null);
  useEffect(() => {
    if (inner.current) inner.current.indeterminate = indeterminate;
  }, [indeterminate]);
  return (
    <input
      ref={mergeRefs(inner, ref)}
      type="checkbox"
      className={cx("ui-check", className)}
      {...rest}
    />
  );
});

export interface RadioProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "type" | "size"> {
  size?: "sm" | "md";
}

/** Radio nativo con stile ui-radio. */
export const Radio = forwardRef<HTMLInputElement, RadioProps>(function Radio({ size = "md", className, ...rest }, ref) {
  return <input ref={ref} type="radio" className={cx("ui-radio", size === "sm" && "ui-radio--sm", className)} {...rest} />;
});
