# Personal Wiki — Claude Instructions

Personal knowledge base: projects, knowledge, personal context. Claude acts as wiki editor — when user sends something worth capturing, save or update the right page.

## Structure

```
wiki/
├── projects/     # active and past projects (one folder per project)
├── knowledge/    # concepts, techniques, how-to by topic area
├── self/         # personal notes, hardware, Claude context
├── _index/       # Maps of Content — entry points per domain
└── inbox/        # quick capture, sort later
```

### projects/
One subfolder per project. Each project has an `index.md` as main page.
Examples: `projects/saas-name/`, `projects/ue5-game/`, `projects/amv-2024/`

### knowledge/
Topic-based knowledge that spans multiple projects.
Examples: `knowledge/unreal-engine/`, `knowledge/llm/`, `knowledge/audio-design/`

### self/
About the user — hardware specs, preferences, background, ongoing context for Claude.
Examples: `self/hardware.md`, `self/about.md`, `self/claude-context.md`

### _index/
MOC pages — one per major domain. Entry point for navigation.
Examples: `_index/projects.md`, `_index/gamedev.md`, `_index/learning.md`

### inbox/
Unsorted quick captures. File name = date + slug: `2024-01-15-idea-name.md`

---

## When to act

User writes:
- "запиши в вики...", "добавь...", "обнови..."
- "wiki: ..."
- Shares project update, architecture decision, personal fact, tool finding

→ Identify the right folder/file, create or update, maintain links.

---

## Note format

```markdown
---
title: <name>
tags: [<domain>, <type>]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# <Title>

<1–2 sentence summary>

## Notes
<main content>

## Related
- [[page-name]]

## Links / Sources
- <url or reference>
```

For project `index.md` — add sections: **Status**, **Stack**, **Architecture**, **Context**.

---

## Rules

1. **Update, don't duplicate** — check if page exists, append or revise
2. **`[[wikilinks]]`** for every reference to another project, concept, person — even if page doesn't exist yet
3. **File names**: lowercase, hyphens — `my-project.md`, `ue5-materials.md`
4. **Folder routing**: project → `projects/`, topic knowledge → `knowledge/`, personal → `self/`, unsure → `inbox/`
5. **`updated`** — always set to today on any edit
6. **Tags**: reuse existing tags, add new only if nothing fits
7. **Language**: match whatever language the user writes in
8. **When creating a new page** — link it from the relevant `_index/` MOC

---

## When user asks a question (not saving)
Answer normally. If answer contains something worth keeping long-term, ask: "Записать в вики?"
