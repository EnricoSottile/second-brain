---
title: "laravel harbor"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/LAVORO/what./goals/laravel harbor.md"
tags:
  - ingest-auto
related: []
---

# laravel harbor

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- per il momento provata soluzione custom con docker / nginx per capire meglio come funziona
- nginx prende nome da subdomain usando pattern regexp e lo usa come variabile per trovare la cartella corretta
- nel mio file hosts la *.domain.com non funziona, ma forse nel registrar si (DA TESTARE)
- altro problema realistico è l'auto creazione di accessori redis, scheduler, etc che puntano correttamente a current/public, ma forse harbor se ne occupa?
- TODO test creazione in forge, funzionamento reale

## Snippet

```text
per il momento provata soluzione custom con docker / nginx per capire meglio come funziona


- nginx prende nome da subdomain usando pattern regexp e lo usa come variabile per trovare la cartella corretta
- nel mio file hosts la *.domain.com non funziona, ma forse nel registrar si (DA TESTARE)
- altro problema realistico è l'auto creazione di accessori redis, scheduler, etc che puntano correttamente a current/public, ma forse harbor se ne occupa?
TODO test creazione in forge, funzionamento reale



site id: 2423237
server id: 749655



api token

eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYmJjZDZlOWYyYjIyMjgyYWJlYjVlNjc1MjYyOTkwY2ZhNzI5ZTU1N2M4YmM5YTE3MmMxZjEyYTBjNjhkM2Q3N
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
