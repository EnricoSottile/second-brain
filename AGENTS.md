# Agent Contract for Private Brain

This repository is a private second-brain workspace.

## Guardrails

- `raw/` is read-only source input.
- `wiki/` is writable and maintained.
- Keep `wiki/index.md` as canonical map.
- Keep `wiki/log.md` append-only.
- Keep bootstrap non-destructive: never overwrite existing files automatically; use `.bootstrap-merge/` candidates for safe manual merges.
- Do not run/suggest ingest until `raw/` contains at least one real source file (not only `.gitkeep`).
- Install hooks only after first successful private ingest/sync.
