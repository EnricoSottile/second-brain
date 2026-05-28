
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
2) nop:import-orders
3) emarsys:import-contacts
4) stop other running jobs, then 
	1) shopify:migrate-legacy-contacts
	2) ~~shopify:sync-products-skus~~
	3) shopify:import-legacy-orders
5) once go live is confirmed, older data could be deleted to preserve space 





gid://shopify/Customer/24006027084160

gid://shopify/Customer/24004966678912

35070 - 35033