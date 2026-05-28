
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
	- esempio metodo `$middleware->web(prepend: [])` usa i named arugments per specificare dove
	- nello stesso file si registrano le eccezioni

EP 3:
- scheduling moved to `routes/console.php` puoi attaccare il metodo direttamente al comando o usare la Schedule facade

EP 4
- missing api.php file - add these dependencies with `php artisan install:api`
- `stateFulApi` needs to be added as middleware if you want that functionality
- add `HasApiTokens` to user model, then migrate
- also `php artisan install:broadcasting`

EP 5
 - by default it adds SQLITE as db

EP 6
- Dumpable trait - posso usare `->dd` o `->dump` direttamente nelle query, `User::get()->dd()->take(5)` è comodo per **chain method calls**

EP 7
- limitless limit for for SQL eager load. Puoi passare una closure all'eager load, specificando quanti item prendere. 
	- laravel 10:
		-  `$user->with('latestPosts')`
		- latestPosts è un metodo aggiuntivo nel modello
	- laravel 11
		- `$user->with(['posts' => fn ($query) => $query->latest()->limit(5)] )`
		- non serve più estrarre la logica accessoria in un metodo separato

EP 8
	- memoization: invece di chiamare più volte un metodo, fino a laravel 10 potevi usare una proprieta statica:
		- `private static $fileList`
		- `self::$fileList ??= File::files(...)` (short syntax copiata da laracasts)
	  - Laravel 11:
		  - wrap the method inside the `once(fn () => ...)`
		  - in pratica è un helper che mette in cache la variabile in automatico (per la durata del lifecycle, non oltre)
		  - differenti istanze della stessa classe, restituiranno valori diversi -> in pratica funziona proprio come salvare il valore in proprieta di classe, non è cache globale

EP 9
- laravel 11 allows a **protected casts method** so that you can use function syntax.
- interessante notare come usa il cast (anche in L 10) per trasformare determinati oggetti DB direttamente in collezioni
	- `'settings' => AsCollection::using(SettingsCollection::class)`,
	- `'achievements' => AsEnumCollection::of(Achievement::class)`

EP 10
- il rate limiter ora include un "perSecond", così che puoi specificare multipli constraint.
	- immagina vuoi dire 1000 al minuto max. Ma vuoi anche specificare non più di 60 al secondo
	- `RateLimiter::for('api', function ($request) {`
		  `return [`
			  `Limit::perSecond(60)->by(auth()->id()),`
			  `Limit::perMinute(1000)->by(auth()->id())`
		  `]`
	  `})`  

EP 11
- DX improvement. Già in Laravel 10 c'era il modo per fare richieste multiple allo stesso tempo (invece di sequenziali) usando `Http::pool`
- Laravel 11 inserisce la possibilità di fare retry al suo interno per fare il **retry** delle chiamate se qualcosa va storto

EP 12
- mostra innanzitutto come usare **batchable jobs** (per gestire grandi datasets) senza tenere tutto in memoria
- encryption key rotation- il valore env `APP_PREVIOUS_KEYS` permette di usare le chiavi vecchie (nel caso di rotazione), separandole con virgola. Così da permettere a un job di migrare sulle chiavi nuove un eventuale cripted value
- eviterei di usare questa funzione (e anche il crypting almeno se non necessario)

EP 13
- when creating tests, it will automatically detect if using phpunit or pest, and create the correct testcase

EP 14
- tests for job
- usando `->withFakeQueueInterfactions()` abbiamo a disposizione asserzioni in più per gestire i casi delle queue `->assertReleased()`,  `->assertDeleted()`
