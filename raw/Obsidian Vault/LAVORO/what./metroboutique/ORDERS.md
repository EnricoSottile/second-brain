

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