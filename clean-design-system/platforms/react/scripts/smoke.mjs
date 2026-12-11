// Smoke test: compila demo/App.tsx con esbuild e la rende lato server.
// Uso: npm i && node scripts/smoke.mjs
import { build } from "esbuild";
import { mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const out = mkdtempSync(join(tmpdir(), "cds-smoke-"));
const file = join(out, "smoke.mjs");

try {
  const result = await build({
    stdin: {
      contents: `
        import { createElement } from "react";
        import { renderToString } from "react-dom/server";
        import App from "./demo/App";
        export const html = renderToString(createElement(App));
      `,
      resolveDir: root,
      loader: "tsx",
      sourcefile: "smoke-entry.tsx",
    },
    bundle: true,
    platform: "node",
    format: "esm",
    banner: { js: 'import { createRequire } from "node:module"; const require = createRequire(import.meta.url);' },
    define: { "process.env.NODE_ENV": '"production"' },
    jsx: "automatic",
    loader: { ".css": "empty" },
    write: false,
    logLevel: "warning",
  });
  writeFileSync(file, result.outputFiles[0].text);
  const { html } = await import(pathToFileURL(file).href);

  const required = ["ui-table", "ui-datepicker", "ui-kpi", "ui-chart", "ui-navbar", "ui-radio-card", "ui-toggle", "ui-pagination"];
  const missing = required.filter((c) => !html.includes(c));
  console.log(`HTML: ${html.length} caratteri`);
  for (const c of required) console.log(`${missing.includes(c) ? "MANCA" : "ok   "} ${c}`);
  if (/\u2014/.test(html)) {
    console.error("Trovato un trattino lungo nell'HTML.");
    process.exitCode = 1;
  }
  if (missing.length) process.exitCode = 1;
  else console.log("Smoke test superato.");
} finally {
  rmSync(out, { recursive: true, force: true });
}
