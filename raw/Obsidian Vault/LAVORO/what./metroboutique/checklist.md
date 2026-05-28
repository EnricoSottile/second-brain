![[Screenshot 2025-11-17 alle 17.43.34.png]]


- [x] orders and clients migrations code
	- [x] customers actual migration
	- [ ] orders migration
	- [x] adding product id (when ready - I have sync SKUs command)
	- [x] enable orders/paid webhook (and all others)
	- [ ] how to handle the remaining orders/customers that won't be migrated during switch to go live?
- [x] password reset bulk or otp
- [x] **code for 2nd step of migration: concatenating latest data** !!!
	- [x] Validate strategy with denys, propose new subsets exports
	- [x] I will need to map "open" orders fields as well
- [x] automation / flow / frontend to hide products without stock
- [x] re-sync customers with correct language
- [x] post launch: schedule a "reconciler" script for things that might have been missing from synchronizing?



**Newsletters**
- [x] subscribe flow
- [x] consent update flow (from admin panel)
- [ ] user profile frontend buttons
- [ ] subscription cancel in email
- [x] user deleted

**Loyalty**
- [x] subscribe flow
- [ ] frontend buttons (from profile)
- [ ] consent update flow (from admin panel, optional)
- [x] frontend components for checking points (checkout and others)
	- [ ] and test with Gift cards

**Frontend**
- [x] Language selector in website
- [ ] you have been unsubscribed page/alert (Optional, low prio)
- [ ] Edit personal info page
- [x] **Url redirects** !!!
	- [x] validating products, then creating import
		- [x] 1: full sync
		- [x] 2: delta sync

**External**
- [x] Andreas / ERP
- [x] Juliane / App
	- [ ] Wishlist migration
	- [x] IDS shopify migration
		- [x] 1: full sync
		- [x] 2: delta sync
- [ ] Web extend (agreed with Denys it will wait after go live)

**More**
- [ ] Diagrams and documentation for client
- [ ] QA cases
- [ ] Tighten CORS 
- [x] Repository branches, tests and permissions
- [x] Nightwatch and Sentry
- [x] backup


**Go live checklist**
[[Website launchlist]]


ORDERS
// l'utente che si registra ma non ho migrato, Comunque si sincronizza correttamente con emarsys.

// per quanto riguarda in seguito la migrazione ordini e utente, dovrei fare un check se utente esiste già, non crearlo, ma aggiorna solo il mapping

// gli ordini verranno migrati normalmente quando completi



// TODO
quando finisce la mgirazione, aggiusta la funzionalità delete orders
// restore all deleted_at creted_on today o use id

// poi cambia il codice del comando




Okay, tutti i comandi "1st time" devono essere lanciati localmente, perchè da CLI ssh va in timeout la connessione. Però sembrava stabile



- ~~domattina prima cosa rimuovi i prodotti errati.~~
	- ~~poi informa lidia~~
- ~~ho lanciato inventory sync~~
- poi fai colors sync
	- poi dovresti fare i redirects.


- products -> set all as sales channel
- use "status" > listed/unlisted/drafrt for visibility
- workflow_status metafield on variant level
- stockzl did not sync??
- must use API for regular visibility


ordine:
1. ~~migrazione contatti emarsys~~
2. ~~colors sync~~
3. flow hide / show products

per i vari "delta"
- mi segno come "created_at / updated_at" magari a partire da 8 dicembre (o anche inizio dicembre chissene) - a meno che, eventualmente, li rilancio? perchè se uso updated_at me li aggiornerà tutti purtroppo
Già perchè farò il "change sales channel o così via". Va be almeno lo testo





TUTTE le task pending
- show / hide automation flow or script
- next product sync Akeneo
	  - add product association
	  - family stuff
	  - eventually disable media
  - pending
	  - Juliane wishlist
	  - redirects topic
	  - complementary / related
	  - tags / smart collections
	  - colors??
	  - shopify ids sync
  - webhooks - re enable or create script
  - check "headless store" why there's a duplicate
  - I should add a reconciler job for User creation / update at least
- Compare at price
https://what-digital.slack.com/archives/C08V1MTKQ5A/p1765795323176989



https://shopify.dev/docs/api/usage/bulk-operations/imports