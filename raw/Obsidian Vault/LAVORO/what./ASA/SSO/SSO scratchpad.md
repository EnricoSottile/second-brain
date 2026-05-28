
look into oauth by okta
- https://auth0.com/
- laravel passport (custom)



test user for registration

	enrico+asa@what.digital
	dH;~>5zw_R;8Z;h

test user for implementation
	enrico+testuser@what.digital
	Pass1234!


using login with existing user, payload to app

```
{
  "sub": "auth0|66f2ae6713878c2ea066a3cc",
  "nickname": "enrico+testuser",
  "name": "enrico+testuser@what.digital",
  "picture": "https://s.gravatar.com/avatar/18c629091552dab9a5980e940baee4e1?s=480&r=pg&d=https%3A%2F%2Fcdn.auth0.com%2Favatars%2Fen.png",
  "updated_at": "2024-09-24T12:20:17.149Z"
}
```

new user creation on the fly
	enrico+test2@gmail.com
	Pass1234!

```
{
  "sub": "auth0|66f2aec513878c2ea066a43e",
  "nickname": "enrico+test2",
  "name": "enrico+test2@gmail.com",
  "picture": "https://s.gravatar.com/avatar/5d8401a3b94aec22b48f788278a70192?s=480&r=pg&d=https%3A%2F%2Fcdn.auth0.com%2Favatars%2Fen.png",
  "updated_at": "2024-09-24T12:21:25.985Z"
}
```

test user created in asa-profiles.test for testing the bulk user import
	enrico+sso@test.com
	Pass1234!






1. setup iniziale come descritto da okta nella quickstart
2. rimuovi rotte laravel (include dir auth)
3. se c'è inertia è necessario il fix per la rotta ajax  (nello specifico usare Inertia::location invece di redirect)
4. implementare userRepository e provider per associare okta user a DB user
5. implementare logout chiamando via api o qualche altro sistema il tenant/logout + logout applicazione corrente
6. update mail / pass

misc
1. logiche varie finali di creazione utente o solo login 
2. migrazioni / associazioni ecc


https://dev-asa-test.eu.auth0.com/u/signup


https://community.auth0.com/t/laravel-auth0-override-userprovider-issue-with-cached-user/150263


**TODO**
Profiles: during registration, check if user exists in SSO DB as well


flow reg funziona ma redirect email sbagliato

DEVI rifare il setup finale del SSO per produzione
- dovrai usare la CLI e il login per scaricare le .app e .api
- devi usare il grant credentials dall api
- devi migrare gli utenti
- e testare le password
- devi evitare usare clienti veri per via di email vera
- devi fare il symlnink (o usare hooks?)
- password reset OK
- brandizzare email di okta
- import utenti da toolbox? Si ma poi come funzionerà membership? - magari faccio un merge oppure creo di default non member
- setup dominio SSO



per toolbox
- devi sistemare step di registrazione e utenza


Secondary
- remove unused grants
- ci vorrà una test suite giusto per garantire che le funzinoalità non si rompano... da vedere dopo