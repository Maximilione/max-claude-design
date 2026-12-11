import { createContext, useCallback, useContext, useEffect, useMemo, useState } from "react";
import type { ReactNode } from "react";

export type Theme = "light" | "dark" | "graphite" | "midnight";
export type ThemeSetting = Theme | "system";
export const themes: Theme[] = ["light", "dark", "graphite", "midnight"];

export interface ThemeContextValue {
  /** Scelta salvata: un tema o "system". */
  theme: ThemeSetting;
  /** Tema effettivo in uso. */
  resolvedTheme: Theme;
  setTheme: (theme: ThemeSetting) => void;
}

const ThemeContext = createContext<ThemeContextValue | null>(null);

export interface ThemeProviderProps {
  children?: ReactNode;
  /** Tema controllato. */
  theme?: ThemeSetting;
  /** Tema iniziale se non c'è nulla in memoria. Default: "system". */
  defaultTheme?: ThemeSetting;
  onThemeChange?: (theme: ThemeSetting) => void;
  /** Chiave di localStorage. null per non salvare. Default: "cds-theme". */
  storageKey?: string | null;
}

const isSetting = (v: unknown): v is ThemeSetting => v === "system" || themes.includes(v as Theme);

function readStored(key: string | null): ThemeSetting | null {
  if (!key || typeof window === "undefined") return null;
  try {
    const v = window.localStorage.getItem(key);
    return isSetting(v) ? v : null;
  } catch {
    return null;
  }
}

function systemTheme(): Theme {
  if (typeof window === "undefined" || !window.matchMedia) return "light";
  return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
}

/** Imposta data-theme su <html>. Con "system" lo toglie e segue il sistema. */
export function ThemeProvider({
  children,
  theme: controlled,
  defaultTheme = "system",
  onThemeChange,
  storageKey = "cds-theme",
}: ThemeProviderProps) {
  const [inner, setInner] = useState<ThemeSetting>(() => readStored(storageKey) ?? defaultTheme);
  const theme = controlled ?? inner;
  const [system, setSystem] = useState<Theme>(systemTheme);

  useEffect(() => {
    if (typeof window === "undefined" || !window.matchMedia) return;
    const mq = window.matchMedia("(prefers-color-scheme: dark)");
    const update = () => setSystem(mq.matches ? "dark" : "light");
    update();
    mq.addEventListener?.("change", update);
    return () => mq.removeEventListener?.("change", update);
  }, []);

  useEffect(() => {
    const root = document.documentElement;
    if (theme === "system") root.removeAttribute("data-theme");
    else root.setAttribute("data-theme", theme);
  }, [theme]);

  const setTheme = useCallback(
    (next: ThemeSetting) => {
      if (controlled === undefined) setInner(next);
      if (storageKey) {
        try {
          window.localStorage.setItem(storageKey, next);
        } catch {
          /* localStorage non disponibile: il tema vale solo per la sessione */
        }
      }
      onThemeChange?.(next);
    },
    [controlled, storageKey, onThemeChange],
  );

  const value = useMemo<ThemeContextValue>(
    () => ({ theme, resolvedTheme: theme === "system" ? system : theme, setTheme }),
    [theme, system, setTheme],
  );

  return <ThemeContext.Provider value={value}>{children}</ThemeContext.Provider>;
}

/** Tema corrente e setter. Va usato dentro ThemeProvider. */
export function useTheme(): ThemeContextValue {
  const ctx = useContext(ThemeContext);
  if (!ctx) throw new Error("useTheme va usato dentro <ThemeProvider>.");
  return ctx;
}

export { systemTheme };
