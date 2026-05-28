---
title: "Migration part 2"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/LAVORO/what./metroboutique/Migration part 2.md"
tags:
  - ingest-auto
related: []
---

# Migration part 2

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- 2. creazione e download dump (potrebbe far fatica vista la dimensione)
- 2. sync fields in locale (così ho meno rischi)
- La migrazione verrà fatta in locale manualmente, così da aver maggior controllo sul processo
- Farò comunque un update degli script per velocizzare il processo
- 1) download dump from production, and keep as backup

## Snippet

```text
Opzione 1: locale

1. completare migrazione online
	1. sync di tutti i campi, product ids, etc
	2. creazione e download dump (potrebbe far fatica vista la dimensione)
2. aggiunta di nuovi campi in locale
	1. correzioni codice e altro
	2. sync fields in locale (così ho meno rischi)
3. upload e import del file





conviene un approccio ibrido
La migrazione verrà fatta in locale manualmente, così da aver maggior controllo sul processo
Farò comunque un update degli script per velocizzare il processo
una volta validato, mando online



1) download dump from production, and keep as backup
	1) mysqldump -uforge -p -e "metroboutique_connector" | bzip2 > metro_backup.sql.bz2
	2) get pwd from .env
2
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
