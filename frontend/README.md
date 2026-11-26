# CraveIt – Frontend

CraveIt hjälper användare att hitta restauranger i Stockholm och Uppsala. Frontend använder React, TypeScript, Vite och CSS. Den anropar Java-tjänsternas REST-API:er från webbläsaren och använder `keycloak-js` för inloggning.

Frågeflödet samlar in fritext, stad, budget och eventuella allergier eller kostval. Resultatvyn visar upp till tre restauranger. Detaljvyn visar restauranguppgifter, betyg och menyn med tillgängliga beskrivningar och priser. Gränssnittet har ljust, mörkt och systemstyrt tema samt statusindikatorer för backendtjänsterna.

## Lokal start

Använd Node.js 22 (minst 22.22.2) (samma huvudversion som i CI), samt npm. Starta MySQL, Keycloak och Restaurant Service och importera testdata enligt [överlämningen](../docs/overlamning.md#bygga-och-starta). Starta även AI Recommendation Service för att prova inloggade rekommendationer.

Kör från `frontend/`:

```sh
npm ci
npm run dev
```

Öppna `http://localhost:5173`. Vite kräver att port 5173 är ledig. Standardadresserna är Restaurant Service på port 8080, AI Recommendation Service på 8081 och Keycloak på 8180. Vid andra adresser används Vite-variablerna i [överlämningen](../docs/overlamning.md#miljövariabler-och-hemligheter).

## API och inloggning

| Flöde | Anrop och beteende |
|---|---|
| Gästsökning | `GET /api/restaurants/search` med `city` och `maxPrice`, samt `GET /api/dishes/search` med `dishName` och `maxPrice`. Fritexten matchas som delsträng i rättens namn. Frontend kopplar ihop träffarna via restaurang-ID och visar upp till tre restauranger sorterade efter betyg. |
| AI-sökning | `POST /api/recommendations` med Bearer-token och JSON-fälten `query`, `city`, `maxPrice` och `allergens`. AI-tjänsten väljer bland kandidater från Restaurant Service och kan ge en kort motivering. |
| Restaurangdetaljer | `GET /api/restaurants/{id}` hämtar restaurangen. Frontend hämtar `GET /api/dishes` och väljer menyrätter för restaurangens ID. |
| Tjänststatus | `GET /health` på respektive konfigurerad tjänst. |

Budgetvalen skickas som övre prisgräns per rätt, i ordningen `200`, `500`, `1000` och `999999` kronor. Intervallens nedre gränser används inte i frågeflödet.

Vid sidstart kontrollerar Keycloak om en session redan finns. Inloggning och utloggning går via realmen `craveit` och den publika klienten `craveit-frontend`, som använder PKCE (S256) för inloggning. Appen försöker förnya token inför AI-anrop. Den som väljer att logga in från gästresultatet kan återuppta frågeflödet med svar som sparats tillfälligt i fliken. AI-endpointen kräver en giltig token och kontrollerar ingen särskild realmroll.

## Test, lint och bygge

```sh
npm test
npm run lint
npm run build
```

Testerna använder Node.js testkörare och täcker bland annat sökflöde, API-svar, felhantering, detaljvy och tema. Oxlint kontrollerar koden. Bygget typkontrollerar med TypeScript och skriver statiska filer till `dist/`. `npm run preview` förhandsvisar bygget lokalt. För att testa integrationerna via förhandsvisningen behöver dess origin tillåtas i Keycloak och backendens CORS-konfiguration.

## Kända begränsningar

- Gästsökningen matchar fritexten i rättens namn och använder endast budgetens övre gräns. 
- Gäst- och reservsökningen saknar allergi- och kostfilter. AI:n utgår från rätternas namn och beskrivningar. Detaljvyn visar hela den registrerade menyn oavsett allergi-, kost- och budgetval. Kontrollera alltid ingredienser och allergener med restaurangen.
- Om AI-API:t svarar med ett reservmeddelande gör frontend en gästsökning. Nätverksfel, timeout och ogiltiga svar visas som sökfel. Om Keycloak-initieringen misslyckas renderas appen inte, vilket även kan blockera gästsökningen.
- Betygen i testdatat är fiktiva. Restaurang-API:t levererar inga restaurangspecifika bildadresser, så korten visar en reservbildsyta.
