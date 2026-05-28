
EP 1-2:
- general playground, when conversating via API you must give back as context what was said before (basically, return past responses). Otherwise chatgpt doesn't remember

EP: 3
- uses laravel prompts package for Command line help
- interesting syntax like javascript to import `use xx/xx/{text, class, etc}`
- uses open ai laravel package wrapper to interact with API che tra l'altro contiene link alla documentazione

EP 4 
- dimostrazione di come trasformare il testo in voce con openai
- qualche trucchetto con session() per velocizzare

EP 5
- generazione immagini (anche qui incrementalmente), di modo da poterla rifinire prompt via prompt
- in pratica ogni volta che manda un prompt, qui lo salva in un array (come prima)
- ad ogni nuovo invio prende tutti quei prompt creati dall utente e fa un `implode` di modo da restituirlo come singola stringa. Non sono del tutto sicuro se inoltre restituisce la vecchia url generata, ma non credo. Secondo me è solo una questione di UX utente 

EP 6
- use AI to detect comment spam.
- interessante perchè openAI di solito risponde con paragrafi di testo. Come lo "parsi"?
- chiede a openai di restituire JSON
- comodo che usa <<<EOT (heredoc) per inserire il testo facilmente![[Screenshot 2024-04-13 alle 14.58.52.png]]


EP 7
- fa un refactor della regola sopra da usare tramite laravel Rule class



EP 8 
- open ai **Assistant API**
- gli puoi dare assets da "mangiare" così che possa rispondere specificamente a riguardo



https://laracasts.com/series/fun-with-openai-and-laravel/episodes/8