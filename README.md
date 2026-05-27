# wiki-skill

Claude Code skill for personal wiki management. Adds `/wiki` slash command for saving notes, architecture decisions, and project context across sessions.

## What it does

- `/wiki save` — save something from current session to wiki (shows draft, waits for confirmation)
- `/wiki get <topic>` — load relevant wiki context into session
- `/wiki start` — initialize wiki structure on a new machine

## Install

```powershell
.\install.ps1 -WikiPath "C:\path\to\your\wiki"
```

The script:
1. Creates wiki folder structure (`projects/`, `knowledge/`, `self/`, `_index/`, `inbox/`)
2. Copies `CLAUDE.md` wiki instructions to wiki root
3. Installs the skill to `~/.claude/commands/wiki.md` with your path patched in

Restart Claude Code after install. Then verify with `/wiki`.

## Requirements

- Claude Code (desktop or VS Code extension)
- PowerShell 5+
