# Gemensam sökfelhantering

`src/searchSupport.ts` används av nuvarande restaurangsökning och kan
återanvändas av framtida komponenter utan nya API-kontrakt eller filterlogik.

- `executeSearch(criteria, load, { signal, service?, timeoutMs? })` tar emot
  valfria kriterier och en adapter som returnerar en lista. Resultatet är
  `success`, `error` eller `cancelled`. Tom lista är ett lyckat svar, aldrig
  ett tekniskt fel. Timeout gäller även adaptrar som inte lyssnar på signalen.
- `readApiList(response, valid)` kontrollerar HTTP-status, JSON och varje
  post med adapterns kontraktsvalidator. Anpassa validatorn till aktuellt API.
- `SearchError` bär avsiktliga användarmeddelanden. Okända interna fel
  visas som ett generellt fel, utan att läcka deras interna feltext.
- `searchErrorMessage(error, service)` skiljer nätverksfel, timeout och
  avsiktliga fel. Ange exempelvis tjänstens namn för en framtida adapter.
- `emptySearchMessage()` ger ett neutralt meddelande för valfria sökvillkor.
  Med textargument behålls restaurangsökningens befintliga meddelande.
- `SearchState<T>` beskriver vyns laddnings-, resultat- och feltillstånd.

Framtida komponenter skickar sina kriterier oförändrade till `executeSearch`
och adapterfunktionen. De avgör själva vad en giltig sökning innebär:
tom fritext kan vara giltig med enbart stad eller andra filter. Befintligt
sökfält och API-lager stoppar fortfarande tom fritext utan nätverksanrop.
Ingen framtida filtrering, AI-integration eller ändrad autentisering ingår.

Använd en egen AbortController per sökning och avbryt den vid ny sökning
eller avmontering. Uppdatera inte vyn för `cancelled` eller en avbruten
controllers sena svar. För success med noll träffar visas tommeddelandet;
för error visas meddelandet som alert. Restaurangvyn visar redan detta.

`tests/helpers/reactSearch.mjs` ger `mount(t, Component)` med städning och
`submit(host, text)` för formulärinteraktion. Varje test äger sina mockar.
Nya komponenter med andra kontroller kan komplettera hjälparna utan att
ändra de befintliga testfallen. `tests/search-support.test.mjs` testar
gemensamma kontrakt, medan UI-testerna kontrollerar synliga meddelanden
och lyckad ny sökning efter fel. Kör allt med `npm test`.
