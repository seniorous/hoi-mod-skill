# External Source Priority

Use this order when local vanilla files are insufficient.

## Priority Order

1. Local vanilla game source (highest trust for real behavior).
2. Official HOI4 wiki pages (`hoi4.paradoxwikis.com`).
3. Official tooling docs and repositories (CWTools docs and GitHub repos).
4. Paradox forums and dev diaries.
5. Community tutorials (YouTube, Steam guides, Reddit).

## Why

- Local vanilla files reflect actual parser/runtime behavior in the installed version.
- Official docs explain intended syntax but may lag patches.
- Community sources are useful for workflows and tooling, but must be verified against local examples.

## Reliability Rules

1. Never ship syntax copied only from a video/post without a vanilla/doc cross-check.
2. For modifier keys, verify context in local or official references.
3. For performance-sensitive logic (`on_actions`, scripted GUI refresh), prefer known vanilla patterns.
4. If two web sources disagree, prefer:
- local vanilla behavior,
- then official docs,
- then community.

## Practical Note

In some automation environments, `hoi4.paradoxwikis.com` may return anti-bot or challenge pages.
If that happens, continue with local source analysis and use official tooling repos/community references as secondary support.
