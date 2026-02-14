# Modifier Context Quick Guide

This is a condensed, high-signal checklist merged from prior skill content and source-first practice.

## Most Common Failure Mode

A modifier key can parse successfully but do nothing if used in the wrong context.

## Context Rules

1. Advisor traits (`common/country_leader/*`):
- Place modifiers directly on the trait block.
- Do not wrap in `modifier = {}`.

2. Unit leader traits (`common/unit_leader/*`):
- Place combat/stat effects under `modifier = {}`.

3. National spirits/ideas (`common/ideas/*`):
- Usually use `modifier = {}`.

## Practical Examples

- For CAS-related advisor effects, prefer keys such as `air_cas_efficiency`.
- Do not assume similarly named keys from other contexts are valid.
- When uncertain, find a vanilla trait using the same slot and copy its key style.

## Validation Routine

1. Search vanilla for the exact modifier key.
2. Confirm it appears in the same context you are editing.
3. Run debug mode and check effect tooltip in-game.
4. Keep `error.log` clean before continuing.
