# max-claude-design

Design system personale, neutro e monocromatico in stile Apple, impacchettato come skill. Lo leggono Claude Code e Claude, cosi ogni output esce con la stessa grafica.

## Contenuto

- `clean-design-system/SKILL.md`: le regole (colore, tipografia, spazi, componenti, icone, grafici, movimento, testi, regole per tipo di output, controllo finale).
- `clean-design-system/tokens.css`: variabili CSS, tema chiaro e scuro.
- `clean-design-system/components.css`: componenti con prefisso `ui-`.
- `clean-design-system/reference/tokens.json`: gli stessi valori per Python, Office, React Native.
- `clean-design-system/reference/example.html`: pagina di riferimento.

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
