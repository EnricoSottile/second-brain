


**credentials for test**
- original 
	- mika.hemmo@mhemmo.com
	- Pass1234!
- current, during tests
	- mika.hemmo@mhemmoa.com
	- Pass12345!




TODO in pratica
- [ ] finire email branding
- [ ] testare ed eventualmente usare rotta finale di asa register [facoltativo]
- [x] fix impersonation feature
- [ ] importare tutti gli utenti perchè alcuni ad oggi non esistono
- [ ] migra tutti i codici auth0

Per altre cose leggi sotto


ASA Profiles
- [ ] finire email branding (nulla di super definitivo, ma accettabile)
- [x] check if userProvider is still needed
- [x] Profiles: during registration, check if user exists in SSO DB as well to avoid doubles / e fare parte di toolbox
- [ ] - [ ] fix of impersonation feature
- [x] test button "didn't receve email? send again"
- [x] Login of existing users
- [x] change password of user from within asa profiles
	- [ ] email ASA branding --- sort of ok - discovered how to, TBcompleted
- [x] change email of user
	- [x] further login and logout working correctly
	- [ ] [LOW PRIO] could improve the 403 error page in case link is clicked but email change was "undo"
- [x] common registration flow
	- [x] email verification
		- [ ] email ASA branding --- sort of ok - discovered how to, TBcompleted
		- [x] email landing in registration flow



ASA TOOLBOX
Completato praticamente tutto, usando il login/register di default.
Mail verify ecc funziona tutto
- [x] add user name in dropdown
- [x] fare la parte di registrazione e i vari check
- [x] update userRepo and service class (e anche in asa, va migliorato)



Altro
- [ ] testing automated
- [ ] documentation for other developers
- [ ] todo capire se posso finalmente rimuovere userProvider (che ho copiato per qualche motivo)


- [ ] devo migrare utenti toolbox in okta
	- [ ] anche se tecnicamente non ci sono dati. Forse tanto vale..
	- [x] gli abilito solo la registrazione e via. Anche questa meno prioritaria (tra l'altro sarebbe opzionale.. va be)