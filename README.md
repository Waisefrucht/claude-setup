# claude-setup

Mein persönliches Claude-Code-Setup: Skills, Tools und Einstellungen.

## Installieren

```bash
git clone https://github.com/<dein-name>/claude-setup.git && bash claude-setup/install.sh
```

Auf dem eigenen Rechner einmal ausführen. In der Claude-Cloud ruft das Setup-Skript der Umgebung es bei jedem neuen Container auf.

## Was es installiert

- **Allgemein:** caveman, i-have-adhd, ponytail (+5), grill-me, grilling, find-skills, napkin
- **Design:** anti-slop-design, web-design-guidelines, design-md (134 Design-Systeme)
- **Dokumente:** markitdown (+ Programm `markitdown`)
- **Finanzen:** Anthropic equity-research (9), himself65 market-analysis (11, mit `yfinance`), Joel Lewis wealth + core (41), finanzen-de
- **Gründer:** founder-skill (11)
- **Plugins:** Playwright (Browser-Steuerung, kostenlos)
- **Code:** graphify (Wissensgraph, + Programm `graphify`), RTK (kürzt Befehlsausgaben, Hook)
- **Einstellung:** Opus als Berater (`advisorModel: opus`)

## Ändern

- Fremden Skill hinzufügen: in `install.sh` eine `get`-Zeile und eine `cp`-Zeile ergänzen.
- Eigenen Skill hinzufügen: Ordner `skills/<name>/SKILL.md` anlegen. Er wird automatisch installiert.
