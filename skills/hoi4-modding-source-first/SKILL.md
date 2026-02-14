---
name: hoi4-modding-source-first
description: Source-first Hearts of Iron IV modding workflow. Use when creating or editing HOI4 mods across events, focus trees, decisions, countries, characters, technologies, equipment, AI, map data, GUI, and localization. Trigger on requests mentioning HOI4, Hearts of Iron IV, Clausewitz scripting, focus/event/decision chains, character setup, or mod debugging.
---

# HOI4 Modding Source-First

## Core Rule

Use vanilla game files as the primary specification.
If implementation details are unclear, do not invent syntax. Inspect working vanilla examples first, then adapt.

## Workflow

1. Detect game root.

```powershell
powershell -ExecutionPolicy Bypass -File scripts/detect_hoi4_root.ps1
```

2. Find analogous vanilla code for the exact feature.

```powershell
powershell -ExecutionPolicy Bypass -File scripts/find_vanilla_example.ps1 -Pattern "is_triggered_only = yes" -Subpath "events"
powershell -ExecutionPolicy Bypass -File scripts/find_vanilla_example.ps1 -Pattern "mutually_exclusive =" -Subpath "common/national_focus"
```

3. Read the matched file and linked companion files before editing mod files.

4. Implement with append-first strategy.
- Prefer unique filenames under `common/`, `events/`, `history/`, `interface/`, `localisation/`.
- Overwrite only where engine rules force replacement.

5. Validate in-game with debug mode.
- Launch HOI4 with `-debug`.
- Keep `Documents/Paradox Interactive/Hearts of Iron IV/logs/error.log` clean.

6. Escalate to web references only when vanilla files do not fully answer the question.
- Use `references/source-priority.md` for source ranking.
- Start from official wiki/tooling docs before community posts/videos.

## Source-First Enforcement

If unsure about scope, trigger, effect, or syntax:
1. Locate at least one vanilla implementation with the same mechanic.
2. Open companion files for that mechanic (for example event + localization + on_action caller).
3. Copy structure, then replace IDs and logic.
4. Re-check naming collisions and scope (`ROOT`, `FROM`, `PREV`) before finalizing.

If vanilla and docs disagree, trust live vanilla game files first and treat docs as secondary hints.

## File Map

Use this map to decide where to inspect first.

- Events: `events/`, plus caller from `common/on_actions/`, focus reward, or decision effect.
- Focus trees: `common/national_focus/`, related `localisation/*/*_l_*.yml`, and any scripted effects invoked.
- Decisions and missions: `common/decisions/` and `common/decisions/categories/`.
- Countries: `common/country_tags/`, `common/countries/`, `history/countries/`, `common/characters/`.
- Characters: `common/characters/` + `history/countries/` (`recruit_character`) + portrait `interface/*.gfx`.
- Tech and equipment: `common/technologies/`, `common/units/equipment/`, `common/units/`.
- Hooks: `common/on_actions/`.
- GUI: `interface/*.gui`, `common/scripted_guis/`, and related localization keys.
- Map: `map/definition.csv`, bitmap assets, state files in `history/states/`, strategic regions.
- Audio: `music/`, `sound/`, and related asset registration files.
- 3D/visual assets: `gfx/`, `.gfx`, `.asset`, and entity/model bindings.

## Hard Constraints

- Use ASCII-only folder names and paths for mod directories.
- Use UTF-8 without BOM for most script text files.
- Use UTF-8 with BOM for localization `.yml` files.
- Keep province IDs in `map/definition.csv` continuous and valid.
- Keep map source image formats compliant (`provinces.bmp` must be 24-bit RGB, no alpha).

## References

- See `references/source-navigation.md` for search recipes and implementation checklists.
- See `references/vanilla-examples.md` for real snippets extracted from the installed game files.
- See `references/snippet-templates.md` for concise copy-ready starter blocks.
- See `references/modifier-context-quick.md` for high-risk modifier/scope pitfalls.
- See `references/deep-research-synthesis.md` for condensed knowledge from the provided deep research conversation.
- See `references/source-priority.md` for external source reliability and usage order.
- See `references/research-links-curated.md` for deduplicated, categorized URLs from the research export.

## Scripts

- Use `scripts/detect_hoi4_root.ps1` to locate the local HOI4 install.
- Use `scripts/find_vanilla_example.ps1` to quickly search and preview matching vanilla code.

## Output Standard

When producing mod changes, include:
1. Exact edited file list.
2. Minimal diff-oriented explanation.
3. Which vanilla files were used as references.
