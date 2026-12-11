import { forwardRef, useId } from "react";
import type { CSSProperties, InputHTMLAttributes, ReactNode } from "react";
import { cx } from "../utils";
import { Icon, renderIcon } from "./Icon";
import type { IconSource } from "./Icon";

export interface TextFieldProps extends InputHTMLAttributes<HTMLInputElement> {
  label: ReactNode;
  /** Testo di aiuto sotto il campo. */
  helper?: ReactNode;
  /** Messaggio di errore: sostituisce helper e imposta aria-invalid. Deve dire cosa fare. */
  error?: ReactNode;
  /** Icona a sinistra dentro il campo. */
  icon?: IconSource;
  /** Classe del contenitore .ui-field (className va all'input). */
  fieldClassName?: string;
  fieldStyle?: CSSProperties;
}

/** Campo di testo alto 44 con etichetta, aiuto ed errore. */
export const TextField = forwardRef<HTMLInputElement, TextFieldProps>(function TextField(
  { label, helper, error, icon, fieldClassName, fieldStyle, className, id, ...input },
  ref,
) {
  const auto = useId();
  const inputId = id ?? auto;
  const helpText = error || helper;
  const helpId = helpText ? `${inputId}-help` : undefined;
  const describedBy = cx(input["aria-describedby"], helpId) || undefined;
  const field = (
    <input
      ref={ref}
      id={inputId}
      className={cx("ui-input", className)}
      {...input}
      aria-invalid={error ? true : input["aria-invalid"]}
      aria-describedby={describedBy}
    />
  );
  return (
    <div className={cx("ui-field", fieldClassName)} style={fieldStyle}>
      <label className="ui-field-label" htmlFor={inputId}>
        {label}
      </label>
      {icon ? (
        <div className="ui-search">
          {renderIcon(icon)}
          {field}
        </div>
      ) : (
        field
      )}
      {helpText ? (
        <p id={helpId} className={cx("ui-field-help", error ? "ui-field-help--error" : null)} style={{ margin: 0 }}>
          {helpText}
        </p>
      ) : null}
    </div>
  );
});

export interface SearchFieldProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "size"> {
  /** Nome accessibile. Default: "Cerca". */
  label?: string;
  /** md: alto 36 (barre e tabelle). lg: alto 44 (default). */
  size?: "md" | "lg";
  /** Classe e stile del contenitore .ui-search (className va all'input). */
  wrapperClassName?: string;
  wrapperStyle?: CSSProperties;
}

/** Campo di ricerca con lente. */
export const SearchField = forwardRef<HTMLInputElement, SearchFieldProps>(function SearchField(
  { label = "Cerca", size = "lg", placeholder = "Cerca", wrapperClassName, wrapperStyle, className, style, ...input },
  ref,
) {
  const compact: CSSProperties | undefined = size === "md" ? { height: "var(--control-md)", fontSize: 15 } : undefined;
  return (
    <label className={cx("ui-search", wrapperClassName)} style={wrapperStyle}>
      <Icon name="search" />
      <input
        ref={ref}
        type="search"
        aria-label={label}
        placeholder={placeholder}
        className={cx("ui-input", className)}
        style={compact ? { ...compact, ...style } : style}
        {...input}
      />
    </label>
  );
});
