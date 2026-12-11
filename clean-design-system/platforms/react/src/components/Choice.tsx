import { forwardRef, useId } from "react";
import type { FieldsetHTMLAttributes, InputHTMLAttributes, LabelHTMLAttributes, ReactNode } from "react";
import { cx, useControllableState } from "../utils";
import { Checkbox, Radio, Toggle } from "./Controls";
import type { CheckboxProps } from "./Controls";

export interface ChoiceFieldProps extends Omit<LabelHTMLAttributes<HTMLLabelElement>, "children"> {
  label: ReactNode;
  description?: ReactNode;
  /** Il controllo: Toggle, Checkbox o Radio. */
  control: ReactNode;
  /** Controllo a destra del testo (impostazioni). Default: a sinistra (moduli). */
  trailing?: boolean;
  labelId?: string;
  descriptionId?: string;
}

/** Riga etichetta + descrizione + controllo. Base di Toggle, Checkbox e Radio Field. */
export const ChoiceField = forwardRef<HTMLLabelElement, ChoiceFieldProps>(function ChoiceField(
  { label, description, control, trailing = false, labelId, descriptionId, className, ...rest },
  ref,
) {
  return (
    <label ref={ref} className={cx("ui-choice", trailing && "ui-choice--trailing", className)} {...rest}>
      {control}
      <span className="text">
        <span className="label" id={labelId}>
          {label}
        </span>
        {description ? (
          <span className="desc" id={descriptionId}>
            {description}
          </span>
        ) : null}
      </span>
    </label>
  );
});

export interface ToggleFieldProps {
  label: ReactNode;
  description?: ReactNode;
  checked?: boolean;
  defaultChecked?: boolean;
  onCheckedChange?: (checked: boolean) => void;
  disabled?: boolean;
  size?: "sm" | "md";
  /** trailing nelle impostazioni (default), leading nei moduli. */
  layout?: "leading" | "trailing";
  name?: string;
  className?: string;
  id?: string;
}

/** Toggle con etichetta e descrizione. */
export const ToggleField = forwardRef<HTMLButtonElement, ToggleFieldProps>(function ToggleField(
  { label, description, layout = "trailing", className, id, ...toggle },
  ref,
) {
  const base = useId();
  const labelId = `${base}-label`;
  const descId = description ? `${base}-desc` : undefined;
  return (
    <ChoiceField
      className={className}
      trailing={layout === "trailing"}
      label={label}
      description={description}
      labelId={labelId}
      descriptionId={descId}
      control={<Toggle ref={ref} id={id} aria-labelledby={labelId} aria-describedby={descId} {...toggle} />}
    />
  );
});

export interface CheckboxFieldProps extends CheckboxProps {
  label: ReactNode;
  description?: ReactNode;
  layout?: "leading" | "trailing";
}

/** Checkbox con etichetta e descrizione. Accetta tutte le props dell'input. */
export const CheckboxField = forwardRef<HTMLInputElement, CheckboxFieldProps>(function CheckboxField(
  { label, description, layout = "leading", className, style, ...input },
  ref,
) {
  const base = useId();
  const descId = description ? `${base}-desc` : undefined;
  return (
    <ChoiceField
      className={className}
      style={style}
      trailing={layout === "trailing"}
      label={label}
      description={description}
      descriptionId={descId}
      control={<Checkbox ref={ref} aria-describedby={descId} {...input} />}
    />
  );
});

export interface RadioOption<V extends string = string> {
  value: V;
  label: ReactNode;
  description?: ReactNode;
  disabled?: boolean;
  /** Solo variante card: valore a destra, ad esempio un prezzo. */
  meta?: ReactNode;
}

export interface RadioGroupProps<V extends string = string>
  extends Omit<FieldsetHTMLAttributes<HTMLFieldSetElement>, "onChange" | "defaultValue"> {
  /** Titolo del gruppo (legend). Obbligatorio per l'accessibilità. */
  legend: ReactNode;
  /** Nasconde la legend alla vista, resta per i lettori di schermo. */
  hideLegend?: boolean;
  name?: string;
  options: RadioOption<V>[];
  value?: V;
  defaultValue?: V;
  onChange?: (value: V) => void;
  direction?: "column" | "row";
  size?: "sm" | "md";
  /** card: usa le Radio Card, per scelte importanti come piani e modalità. */
  variant?: "default" | "card";
}

/** Gruppo di 2-5 opzioni esclusive con legend. */
export function RadioGroup<V extends string = string>({
  legend,
  hideLegend = false,
  name,
  options,
  value,
  defaultValue,
  onChange,
  direction = "column",
  size = "md",
  variant = "default",
  className,
  style,
  ...rest
}: RadioGroupProps<V>) {
  const autoName = useId();
  const groupName = name ?? autoName;
  const [current, setCurrent] = useControllableState<V | undefined>(value, defaultValue, (v) => {
    if (v !== undefined) onChange?.(v);
  });
  const card = variant === "card";
  return (
    <fieldset
      className={cx("ui-radio-group", direction === "row" && "ui-radio-group--row", className)}
      style={card ? { gap: "var(--space-8)", ...style } : style}
      {...rest}
    >
      <legend className={hideLegend ? "ui-sr-only" : undefined}>{legend}</legend>
      {options.map((opt) =>
        card ? (
          <RadioCard
            key={opt.value}
            name={groupName}
            value={opt.value}
            title={opt.label}
            description={opt.description}
            meta={opt.meta}
            disabled={opt.disabled}
            checked={current === opt.value}
            onChange={() => setCurrent(opt.value)}
          />
        ) : (
          <ChoiceField
            key={opt.value}
            label={opt.label}
            description={opt.description}
            control={
              <Radio
                name={groupName}
                value={opt.value}
                size={size}
                disabled={opt.disabled}
                checked={current === opt.value}
                onChange={() => setCurrent(opt.value)}
              />
            }
          />
        ),
      )}
    </fieldset>
  );
}

export interface RadioCardProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "type" | "title" | "size"> {
  title: ReactNode;
  description?: ReactNode;
  /** Valore a destra, ad esempio "€ 19". */
  meta?: ReactNode;
}

/** Radio dentro una card selezionabile. Usala dentro un fieldset o un RadioGroup variant="card". */
export const RadioCard = forwardRef<HTMLInputElement, RadioCardProps>(function RadioCard(
  { title, description, meta, className, style, ...input },
  ref,
) {
  return (
    <label className={cx("ui-radio-card", className)} style={style}>
      <Radio ref={ref} {...input} />
      <span className="text">
        <span className="title">{title}</span>
        {description ? <span className="desc">{description}</span> : null}
      </span>
      {meta != null ? <span className="value">{meta}</span> : null}
    </label>
  );
});
