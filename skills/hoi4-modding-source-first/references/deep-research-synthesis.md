# Deep Research Synthesis (Condensed)

Source: user-provided "Deep Research Conversation" export.
Goal: convert broad research notes into execution-ready guidance.

## 1) Stable Engineering Baseline

1. Mod structure uses parallel override/additive loading.
2. Localization files must be UTF-8 with BOM; most script files should be UTF-8 without BOM.
3. Debug-first workflow is mandatory: launch with `-debug`, monitor `error.log`, iterate quickly.
4. Scope correctness (`ROOT`, `FROM`, `PREV`, scope switching) is the main logic failure point.
5. Modern event pattern should prefer explicit triggering (`is_triggered_only = yes`) over heavy periodic checks where possible.

## 2) High-Impact Systems to Treat as Coupled

1. Country implementation:
- `common/country_tags` + `common/countries` + `history/countries` + `common/characters` + localization

2. Narrative implementation:
- focus + decision + event + on_action hooks + localization + AI weights

3. Military implementation:
- technology + equipment archetype/type + unit tags/battalions + templates/OOB + AI production/front logic

4. UI implementation:
- `.gui` + `scripted_guis` + variables/arrays + localization + sprite registration

5. Map implementation:
- bitmap resources + `map/definition.csv` + `history/states` + strategic regions + weather

## 3) Repeated Risk Points From Community + Docs

1. Encoding mismatch in localization causes broken text.
2. Incorrect or missing scope silently breaks effects.
3. Wrong context for modifier keys yields no gameplay impact.
4. Overwrite-heavy edits reduce compatibility and increase regression risk.
5. Complex `on_actions` or constant polling logic can hurt performance.
6. Portrait/GFX registration mismatch causes generic portrait fallbacks.

## 4) Source-First Decision Sequence

When implementing any feature:

1. Locate one vanilla analog in local game files.
2. Locate the feature's companion files (caller, localization, gfx, AI).
3. Draft with append-first file strategy.
4. Validate with debug logs and in-game tooltips.
5. Only then consult web references for edge cases or undocumented behavior.

## 5) Research-to-Execution Mapping

Use this mapping to avoid broad, unfocused browsing.

1. Scopes/Triggers/Effects uncertainty:
- check local analog first, then official wiki pages for syntax references.

2. Scripted GUI and AI interaction uncertainty:
- check local `common/scripted_guis` examples first, then wiki docs for `dirty` and AI blocks.

3. Equipment/technology inheritance uncertainty:
- check local `common/units/equipment` and `common/technologies` first, then official docs.

4. 3D model/DDS pipeline uncertainty:
- check local `.asset/.gfx` usage first, then community tutorials/forums for tooling constraints.

## 6) Practical Coverage Status

The research corpus is broad and saturated enough for:
- full-stack HOI4 mod workflows (logic, data, UI, AI, map, assets).

The main remaining challenge is not missing topics, but enforcing:
- source priority,
- context correctness,
- and repeatable validation discipline.
