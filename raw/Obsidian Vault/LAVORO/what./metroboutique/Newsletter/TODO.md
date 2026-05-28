

1. ~~creare flusso subscribe newsletter solo con email (no utente registrato)~~
2. poi aggiungere le varie casistiche
	1. ~~(se quando l'utente si registra esiste già la newsletter)~~
	2. ~~oppure se l'utente registrato va a creare la newsletter~~
	3. opt in in shopify dai vari flussi?



completare parti newsletter:
1) ~~check email quando utente si registra, fare merge dati se necessario, riutilizzare l'id~~
2) ~~i vari flussi (delete, etc)~~
3) ~~pre impostare anche delete contact e unsubscribe~~
4) ~~fare recap situazione per altri~~

completare loyalty

con loyalty mancano un po' di parti e orchestrazione con frontend
1) 1d per gestire flussi quando fai login/register e compagnia bella
2) 1-2d per dare i dati al frontend (componente esterno), checkout API e cosi via
3) 1d web extend - non prioritario. Useremo ancora GTM
4) 1d per finalizzare i flussi + QA

serve anche tempo per migrare dati di nopcommerce





enrico+test3ott@what.digital
solo flag club
esiste già la entry nel club loyalty
mi è arrivata una email di benvenuto loyalty - arriva in automatico senza far null'altro (almeno al momento). Sarà un automazione di emarsys

step 1: testare metodo aggiunta utente al loyalty club in fase di registrazione ( da capire frontend prima)



i punti in più vengono dati dall'ERP dopo la creazione ordine
credo che le parti più importanti rimanenti siano
1) unsubscribe / link redirects etc delle newsletter
2) componenti frontend
3) capire se ci sono cose o flussi mancanti (quindi un recap per Denys)
4) fare il check con l'app
5) sistemare appena possibile sito prod, con configs e webhook etc