

- in cursor puoi inserire .mdc (markdown) files per regole specifiche per l'ai
- queste regole possono essere "referenced" durante la chat
- oppure c'è l'opzione per "farglieli leggere in automatico" oppure associarli a determinati file
![[Screenshot 2025-07-31 alle 11.50.49.png]]

Tipi di prompt
![[Screenshot 2025-07-31 alle 11.51.41.png]]

tips for "rules files in cursor"
![[Screenshot 2025-07-31 alle 16.37.14.png]]![[Screenshot 2025-07-31 alle 16.48.58.png]]

another
![[Screenshot 2025-07-31 alle 16.54.03.png]]
- You can use "**Hygen**" npm package to generate templates. 
- di conseguenza, quando dai un comando all'ai, puoi specificare il comando di hygen per farlo lavorare con quel package

More tips
![[Screenshot 2025-07-31 alle 16.57.47.png]]

**ONE STEP AT TIME**
Go one step at time, don't ask for a full app in a single prompt. iterate over it![[Screenshot 2025-07-31 alle 17.00.07.png]]

example

![[Screenshot 2025-07-31 alle 17.02.31.png]]![[Screenshot 2025-07-31 alle 17.03.05.png]]

When doing database related tasks, always mention the schema if you have it (or connect an mcp)

- when you manually do something, eg: fixing an AI mistake let the AI know you've fixed it, otherwise it might override it later.
- in rules files, suggest "relevant" files to the AI (eg: "use readme.md as reference")

More examples of rules file
![[Screenshot 2025-07-31 alle 17.09.06.png]]


TOOL:
- context7 - una lista di documentazione "aggiornata" che si può buttare dentro un qualsiasi LLM per fargli fare risultati piu precisi (via MCP) - otherwise add links to github readmes
- puppeteer mcp - allows ai to open browser, check console logs, screenshot the page, test it works properly, etc
- mcp - basically they are a way for IDE to use external tools or actions outside of IDE context (model context protocol)
- ni - a package manager to choose between npm bun yarn etc  

Of course don't always trust the AI - review the code


UI rules
![[Screenshot 2025-07-31 alle 18.50.56.png]]

Another tip
![[Screenshot 2025-07-31 alle 19.14.12.png]]
then ask for examples, see if it's hallucinating or not. Otherwise ask for similar tools she is familiar


Another tip - create checklists for complex tasks
Cursor actually ships with a "todo" list functionality that replaces this tip
![[Screenshot 2025-07-31 alle 19.14.47.png]]![[Screenshot 2025-07-31 alle 19.15.23.png]]

![[Screenshot 2025-07-31 alle 19.15.44.png]]
more rules (ide rules)
![[Screenshot 2025-07-31 alle 19.19.36.png]]![[Screenshot 2025-07-31 alle 19.31.04.png]]

- Use TypeScript and ESLint as much as possible - can help the agent
- or classes or similar structures in php

"CONTEXT" is king 


for the UI
![[Screenshot 2025-07-31 alle 19.33.41.png]]- you can also say things: "hey the X button is in the wrong place" and paste the UI


arrivato 1.08