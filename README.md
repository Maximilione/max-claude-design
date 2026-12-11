# max-claude-design

Design system personale in stile Apple, con quattro temi (Light, Dark, Graphite, Midnight), token a tre livelli di enfasi, raggi concentrici e circa 40 componenti, impacchettato come skill. Lo leggono Claude Code e Claude, e rispecchia il file Figma "Clean Design System" (https://www.figma.com/design/MRBGmYjtBQ1SakMNC7Bjz2), cosi ogni output esce con la stessa grafica.

## Contenuto

- `clean-design-system/SKILL.md`: le regole (colore, tipografia, spazi, componenti, icone, grafici, movimento, testi, regole per tipo di output, controllo finale).
- `clean-design-system/tokens.css`: variabili CSS, quattro temi.
- `clean-design-system/components.css`: componenti con prefisso `ui-`.
- `clean-design-system/reference/tokens.json`: gli stessi valori per Python, Office e altri linguaggi.
- `clean-design-system/reference/raggi.md`: regole dei raggi concentrici.
- `clean-design-system/reference/example.html`: la schermata Panoramica del file Figma, in HTML.
- `clean-design-system/platforms/tailwind`: tema per Tailwind v4 e preset per v3.
- `clean-design-system/platforms/react`: 48 componenti React in TypeScript, con ThemeProvider e demo.
- `clean-design-system/platforms/swift`: Swift Package SwiftUI per iOS 16 e macOS 13.
- `clean-design-system/platforms/kotlin`: modulo Jetpack Compose per Android.

Ogni variabile Figma ha la code syntax Web, iOS e Android. `text/high_em` diventa `--text-high-em` in CSS, `CDSColor.textHighEm` in Swift e `CdsTheme.colors.textHighEm` in Kotlin. Se cambi un valore in Figma, aggiorna `tokens.css` e `reference/tokens.json`, poi rigenera i token nativi:

```bash
python3 clean-design-system/platforms/swift/scripts/generate.py
python3 clean-design-system/platforms/kotlin/scripts/generate.py
```

Swift e Kotlin non sono ancora stati compilati: alla prima build in Xcode e Android Studio correggi gli eventuali errori.

## Installazione in Claude Code

```bash
git clone https://github.com/Maximilione/max-claude-design.git ~/max-claude-design
mkdir -p ~/.claude/skills
ln -s ~/max-claude-design/clean-design-system ~/.claude/skills/clean-design-system
```

Con il link simbolico basta un `git pull` per aggiornare. In `~/.claude/CLAUDE.md` aggiungi:

```
Per ogni output visivo senza un brand indicato leggi prima la skill clean-design-system e usa tokens.css.
```

## Installazione in Claude

Comprimi la cartella `clean-design-system` in uno zip e caricala come skill nelle impostazioni di Claude. Ricaricala dopo ogni modifica.

## Fonti

Vedi `clean-design-system/NOTICE.md`.
