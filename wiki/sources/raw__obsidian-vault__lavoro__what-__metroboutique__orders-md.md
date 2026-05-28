---
title: "ORDERS"
type: source
status: draft
updated: 2026-05-28
source_count: 1
source_path: "raw/Obsidian Vault/LAVORO/what./metroboutique/ORDERS.md"
tags:
  - ingest-auto
related: []
---

# ORDERS

## Summary

Auto-generated source note. Review and improve this summary.

## Key Points

- 1) test associazione customer non triggheri emails
- 2) aggiungi blocco webhook (forse solo updated), il create lascialo girare
- 3) check quali utenti mancavano (forse faccio prima a fare check incrociato su shopify)
- //            throw new Exception("Order {$order->id} has no associated customer, or customer has no Shopify ID");
- // TODO later I will need to check this issue as well

## Snippet

```text
sto migrando tutti gli ordini senza customer


quando sarà finito

1) test associazione customer non triggheri emails
2) aggiungi blocco webhook (forse solo updated), il create lascialo girare
3) check quali utenti mancavano (forse faccio prima a fare check incrociato su shopify)
```

if (! $order->customer?->shopify_id) {  
    //            throw new Exception("Order {$order->id} has no associated customer, or customer has no Shopify ID");  
    // TODO later I will need to check this issue as well  
}

```
4) migra loro, poi attaccali all'ordine
```

## Connections

- [[concepts/obsidian-as-source-stream]]

## Open Questions

- Which concepts or entities should this source update?
