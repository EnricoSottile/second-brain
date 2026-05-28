# Private Second Brain LLM Wiki Schema

This private repository mirrors the shared wiki pattern:
1. `raw/` is immutable private source material.
2. `wiki/` is an LLM-maintained private knowledge layer.
3. Shared automation lives in the shared backbone checkout at `../../scripts/`.

## Non-Negotiable Rules

- Never modify files inside `raw/` in-place for normalization.
- All derived knowledge must be written under `wiki/`.
- Every ingest operation appends a line to `wiki/log.md`.
- `wiki/index.md` is the master catalog and must stay current.
- Prefer incremental updates over rewriting whole pages.
- Preserve existing private repository content during bootstrap; resolve starter-template deltas via `.bootstrap-merge/` files instead of overwriting.
- Do not suggest ingest until `raw/` has at least one source file other than `.gitkeep`.
- Suggest `install-hooks` only after first successful private ingest/sync.
