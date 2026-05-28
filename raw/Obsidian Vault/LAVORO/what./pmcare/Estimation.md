
**Admin UI**
- multi lang support (en, de)
- scelta merchant, poi ha una serie di viste (declinate per utente)
- mode: prod/test, un switch lato UI
- webhooks installed / con bottoni install / uninstall

|                  |           |               |
| ---------------- | --------- | ------------- |
| refunds/create   | Installed | btn uninstall |
| orders/updated   | Installed | btn uninstall |
| orders/create    | Installed | btn uninstall |
| orders/cancelled | Installed | btn uninstall |
- tasks:
	- contiene bottoni per triggerare le 5 task principali
	- full order sync
	- order sync (credo un delta)
	- order status synch
	- product stock sync
	- product sync
- poi c'è un log viewer, diviso per tipologia di log (visualizza le cartelle, semplicemente)
	- mostra sia log applicazione
	- che lato merchant
	- si può risolvere con "activity()" oppure con qualche pacchetto log viewer

Sezione no merchant (generica)
- start (hero + links)
- faqs page
- settings
	- merchant info
	- app settings (mostly for connecting to abacus, ftp, etc)
	- tasks settings (frequency)
	- gdpr reports
		- automated request/report creation, nothing to see, but needs to be evaluated
- orders
	- tabella, filterabile, con qualche messaggio, nome, status, e alcune azioni come trasferimenti ad hoc (probabilmente ri usa funzioni dello scheduler)
- orders
	- tabella paginabile, filterabile, sortable, etc.
	- mostra alcuni dati d db, più qualche azione manuale
	- il tracking code è cliccabile, ma poi non funziona




**Database structure**
Il DB attuale ha una struttura piuttosto semplice, dove le uniche tabelle veramente importanti a livello di dati sono "orders" e "products".

Il DB è stato pensato per servire utenti multipli, ma di fatto abbiamo solo pmcare, quindi i dati da migrare sono pochi e "semplici".

Tabelle:
- country_name (a code/name map)
- merchants (shopify user)
- orders
- products
- tasks
- users (admin panel login)

**Orders:**
Tiene traccia degli ordini creati in shopify, eventuali (anche multipli) tracking codes, il costo, lo stato rispetto ad abacus, ed eventuale errore
- id
- orderId
- dateCreated
- dateModified
- merchantID **(per eventuale multi-tenant)**
- orderNo (eg: #14510)
- orderNumber (eg: 14510) - **to check wether one of the twos can be dropped**
- trackingnumber (accepts a comma-separated list of values, for split shipments)
- sent (boolean)
- errorMessage (from the local app)
- amount (float)
- abacus_sent (boolean)
- abacus_status **(int, to be mapped, I see 0,1,2,3,4, maybe more)**
- abacus_id **(string, not all have one, to be mapped)**
- abacus_error
- paid (boolean, ma vedo solo 0, forse non è usato)




- Webhooks install / uninstall functionality and handling
- products, orders, order status and stock synchronizations flows



- Multi language support
- Fields and forms functionality, data validation



MB - check if we can do landing page / custom urls in Shopify