import { useCallback, useRef, useState } from "react";
import type { CSSProperties, MutableRefObject, Ref } from "react";

export type ClassValue = string | false | null | undefined | 0;

/** Unisce classi CSS ignorando i valori vuoti. */
export function cx(...values: ClassValue[]): string {
  let out = "";
  for (const v of values) {
    if (v) out = out ? `${out} ${v}` : v;
  }
  return out;
}

/** Stile con custom property CSS (es. --value). */
export type CSSVars = CSSProperties & { [key: `--${string}`]: string | number | undefined };

/** Stato controllato o non controllato, come gli input nativi. */
export function useControllableState<T>(
  value: T | undefined,
  defaultValue: T,
  onChange?: (next: T) => void,
): [T, (next: T) => void] {
  const [inner, setInner] = useState<T>(defaultValue);
  const controlled = value !== undefined;
  const current = controlled ? (value as T) : inner;
  const onChangeRef = useRef(onChange);
  onChangeRef.current = onChange;
  const set = useCallback(
    (next: T) => {
      if (!controlled) setInner(next);
      onChangeRef.current?.(next);
    },
    [controlled],
  );
  return [current, set];
}

/** Assegna lo stesso nodo a più ref. */
export function mergeRefs<T>(...refs: Array<Ref<T> | undefined>) {
  return (node: T | null) => {
    for (const ref of refs) {
      if (typeof ref === "function") ref(node);
      else if (ref) (ref as MutableRefObject<T | null>).current = node;
    }
  };
}
