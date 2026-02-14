# HOI4 Source Navigation

Use this reference to find the right vanilla analog before implementing.

## Root Discovery

1. Run:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/detect_hoi4_root.ps1
```

2. If detection fails, ask for the HOI4 root path and continue.

## Fast Search Patterns

Run:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/find_vanilla_example.ps1 -Pattern "<regex>" -Subpath "<relative path>"
```

Recommended patterns:

- Event trigger-only: `is_triggered_only\s*=\s*yes` in `events`
- Namespace usage: `add_namespace\s*=` in `events`
- Focus branching: `mutually_exclusive|relative_position_id|shared_focus` in `common/national_focus`
- Character activation: `recruit_character\s*=` in `history/countries`
- On action hooks: `on_startup|on_daily|on_capitulation|on_nuke_drop` in `common/on_actions`
- Equipment inheritance: `is_archetype\s*=\s*yes|archetype\s*=|parent\s*=` in `common/units/equipment`
- Scripted GUI AI and dirty refresh: `context_type|dirty\s*=|ai_enabled\s*=` in `common/scripted_guis`
- Combat tactics: `phase|tactic|enable_tactic` in `common/combat_tactics`
- Audio hooks/assets: `music =|sound =|effect =` in `music` and `sound`
- 3D entity links: `pdxmesh|entity|mesh =` in `.asset` and `.gfx` files

## Coupled File Checklist

Use this checklist to avoid incomplete implementations.

- New event chain:
  - `events/<file>.txt`
  - call sites (`common/on_actions`, focus rewards, decisions, scripted effects)
  - localization keys
  - optional portraits/icons

- New focus branch:
  - `common/national_focus/<file>.txt`
  - triggered effects/events/decisions
  - localization and icons
  - AI weights and branch visibility

- New character or advisor:
  - `common/characters/<TAG>.txt`
  - `history/countries/<TAG - Name>.txt` with `recruit_character`
  - portrait sprite registration (`interface/*.gfx`)
  - localization names/descriptions

- New decision or mission:
  - `common/decisions/<file>.txt`
  - `common/decisions/categories/<file>.txt` if category work is needed
  - localization
  - AI behavior

- New equipment or battalion:
  - `common/units/equipment/*.txt`
  - `common/technologies/*.txt` unlock links
  - `common/units/*.txt` tags and battalion usage
  - localization and icons

- New audio/3D content:
  - `music/`, `sound/`, `gfx/`
  - `.gfx` sprite or entity registration
  - `.asset` model/entity bindings
  - fallback/placeholder behavior check in-game

## Non-Negotiable Modding Rules

- Prefer append-style files over full overwrite when possible.
- Keep localization in UTF-8 BOM.
- Keep script files in UTF-8 without BOM.
- Keep map-related IDs, formats, and ownership mappings valid.
- Keep startup error log free of syntax errors.
