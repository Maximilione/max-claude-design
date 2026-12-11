import { forwardRef } from "react";
import type { HTMLAttributes } from "react";
import { cx } from "../utils";
import { renderIcon } from "./Icon";
import type { IconSource } from "./Icon";
import type { Tone } from "./Tag";

export type AvatarSize = 24 | 32 | 40 | 56;

export interface AvatarProps extends HTMLAttributes<HTMLSpanElement> {
  /** Nome completo: genera le iniziali e il nome accessibile. */
  name?: string;
  /** Immagine opzionale al posto delle iniziali. */
  src?: string;
  size?: AvatarSize;
}

export function initials(name: string): string {
  const parts = name.trim().split(/\s+/).filter(Boolean);
  if (parts.length === 0) return "";
  const first = parts[0]?.[0] ?? "";
  const last = parts.length > 1 ? parts[parts.length - 1]?.[0] ?? "" : parts[0]?.[1] ?? "";
  return (first + last).toUpperCase();
}

const fontSize: Record<AvatarSize, number> = { 24: 11, 32: 13, 40: 15, 56: 20 };

/** Avatar rotondo con iniziali o immagine. */
export const Avatar = forwardRef<HTMLSpanElement, AvatarProps>(function Avatar(
  { name, src, size = 32, className, style, children, ...rest },
  ref,
) {
  const sized = size === 32 ? style : { width: size, height: size, fontSize: fontSize[size], ...style };
  return (
    <span
      ref={ref}
      role={name ? "img" : undefined}
      aria-label={name}
      className={cx("ui-avatar", className)}
      style={src ? { overflow: "hidden", ...sized } : sized}
      {...rest}
    >
      {src ? (
        <img src={src} alt="" width={size} height={size} style={{ width: "100%", height: "100%", objectFit: "cover" }} />
      ) : (
        <span aria-hidden={name ? true : undefined}>{children ?? (name ? initials(name) : null)}</span>
      )}
    </span>
  );
});

export interface FeatureIconProps extends HTMLAttributes<HTMLSpanElement> {
  icon: IconSource;
  tone?: Tone;
  size?: "md" | "lg";
}

/** Icona in riquadro tinto: elenchi di funzioni, stati vuoti. */
export const FeatureIcon = forwardRef<HTMLSpanElement, FeatureIconProps>(function FeatureIcon(
  { icon, tone = "neutral", size = "md", className, ...rest },
  ref,
) {
  return (
    <span
      ref={ref}
      aria-hidden={rest["aria-label"] ? undefined : true}
      className={cx("ui-feature-icon", tone !== "neutral" && `ui-feature-icon--${tone}`, size === "lg" && "ui-feature-icon--lg", className)}
      {...rest}
    >
      {renderIcon(icon)}
    </span>
  );
});
