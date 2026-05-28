---
title: "Todo"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/LAVORO/what./ecommerce/Shopify/rausch/Todo.md"
tags:
  - ingest-auto
related: []
---

# Todo

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- test abilita invoice on fail rau-5 (xk è gia attivo)
- ~~investiga se si può aggiungere una mail specifica quando si paga con rechnung~~
- ~~poi test per questione amazon~~
- poi setup locale di coldfusion e fai vari test li
- ~~roba amzon~~

## Snippet

```text
- test abilita invoice on fail rau-5 (xk è gia attivo)
- ~~investiga se si può aggiungere una mail specifica quando si paga con rechnung~~
- ~~poi test per questione amazon~~
	- poi setup locale di coldfusion e fai vari test li




- ~~roba amzon~~
- ~~email template~~
- ~~poi subito roba giftcard~~
- setup rausch DB locally



chiama https://apps.ecommercify.ch/apps/rausch/functions/orders.cfm?orderID=11820366365046&reinit=true

oppure con fake=1 invece di orderID

// functions/orders.cfm

line: 117 add

<!--- Safely try to fetch metafields and extract custom_delivery_date --->  
<cftry>  
    <cfoutput>🔍 Fetching metafields...<br></cfoutput>  
  
    <cfhttp url="https://#APPLICATION.shop
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
