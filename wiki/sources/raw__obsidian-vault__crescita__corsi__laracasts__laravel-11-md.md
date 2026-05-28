---
title: "Laravel 11"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/CRESCITA/CORSI/laracasts/Laravel 11.md"
tags:
  - ingest-auto
related: []
---

# Laravel 11

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- https://laracasts.com/series/whats-new-in-laravel-11
- rimossi file config superflui
- si possono richiamare con `php artisan config:publish`
- service providers non si registrano più manualmente
- `php artisan make:provider ProviderName`  lo registra in automatico

## Snippet

```text
https://laracasts.com/series/whats-new-in-laravel-11

EP. 1:
- rimossi file config superflui
	- si possono richiamare con `php artisan config:publish`
- service providers non si registrano più manualmente
	- `php artisan make:provider ProviderName`  lo registra in automatico
	- altrimenti registra manualmente in `bootstrap/providers`

EP 2:
- middleware folder is not there by default
	- to modify standard middleware, `AppServiceProvider@boot`
	- In questo file puoi richiamare la classe staticamente, ad esempio `TrimStrings::except([])` or it could take in a function 
	- non c'è più file `kernel.php` - si registra in `bootstrap/app.php`
	- esempio metodo `$middleware->web(prepend: [])` usa i
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
