import { forwardRef } from "react";
import type { HTMLAttributes, ReactNode, Ref } from "react";
import { cx } from "../utils";
import { Icon, isIconName } from "./Icon";
import type { IconSource } from "./Icon";

export interface ListProps extends HTMLAttributes<HTMLDivElement> {}

/** Contenitore delle righe, raggio 16, separatori interni. */
export const List = forwardRef<HTMLDivElement, ListProps>(function List({ className, ...rest }, ref) {
  return <div ref={ref} className={cx("ui-list", className)} {...rest} />;
});

export interface ListRowProps extends Omit<HTMLAttributes<HTMLElement>, "title"> {
  /** Icona o elemento a sinistra (avatar, feature icon). */
  leading?: IconSource;
  title: ReactNode;
  subtitle?: ReactNode;
  /** Testo, tag, toggle o altro a destra. Testo e numeri vanno in .trail. */
  trailing?: ReactNode;
  /** Con href la riga è un link. */
  href?: string;
  /** Mostra il chevron finale (righe che portano a un dettaglio). Default: true se href. */
  chevron?: boolean;
}

/** Riga di lista: leading, titolo, sottotitolo, trailing. */
export const ListRow = forwardRef<HTMLElement, ListRowProps>(function ListRow(
  { leading, title, subtitle, trailing, href, chevron, className, ...rest },
  ref,
) {
  const lead = leading == null ? null : isIconName(leading) ? (
    <Icon name={leading} className="lead" />
  ) : (
    <span className="lead" style={{ display: "inline-flex" }}>
      {leading}
    </span>
  );
  const trail =
    trailing == null ? null : typeof trailing === "string" || typeof trailing === "number" ? (
      <span className="trail ui-num">{trailing}</span>
    ) : (
      trailing
    );
  const showChevron = chevron ?? Boolean(href);
  const content = (
    <>
      {lead}
      <span className="text">
        <span className="title">{title}</span>
        {subtitle ? <span className="sub">{subtitle}</span> : null}
      </span>
      {trail}
      {showChevron ? <Icon name="chevron-right" size={18} style={{ color: "var(--text-low-em)" }} /> : null}
    </>
  );
  if (href) {
    return (
      <a ref={ref as Ref<HTMLAnchorElement>} href={href} className={cx("ui-row", className)} {...rest}>
        {content}
      </a>
    );
  }
  return (
    <div ref={ref as Ref<HTMLDivElement>} className={cx("ui-row", className)} {...rest}>
      {content}
    </div>
  );
});
