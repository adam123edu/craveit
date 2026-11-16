# Restaurang- och maträttssökning (CRAVE-92)

## Befintlig kod och API-kontrakt

Den granskade branchen innehöll CRAVE-30:s sökfält, CRAVE-31:s resultatkort
och CRAVE-38:s maträttssökning. Ingen CRAVE-32-integration eller CRAVE-37-
restaurangsökning fanns i aktuell kod eller lokalt tillgängliga Git-refs.
Ingen annan gruppmedlems integration har ersatts eller cherry-pickats.

Sökningen använder endast befintliga läsendpoints:

- `GET /api/restaurants`: riktiga restauranger från MySQL. Frontend gör
  delsträngsmatchning på namn och `category`, utan skillnad på skiftläge.
- `GET /api/dishes/search?dishName=…`: backend gör skiftlägesokänslig
  delsträngssökning på maträttens **namn**, inte beskrivning eller synonymer.

Träffarna slås ihop med `DishResponse.restaurantId`. Varje restaurang visas
en gång och får endast de maträtter som sökendpointen faktiskt returnerat.
Restauranger med enbart namn-/mattypsträff får inga påhittade maträttsträffar.
Resultatet sorteras på restaurangnamn. API-parametrar URL-kodas.

Restaurangernas nuvarande kontrakt är `id`, `name`, `city`, `address`,
`category`, `website`. Maträtterna har `id`, `restaurantId`,
`restaurantName`, `name`, `description`, `price`. Typerna finns i
`src/types/restaurant.ts` och `src/types/dish.ts`.

`restaurantSearch.ts` hanterar hämtning, svarskontroll och sammanfogning.
`RestaurantSearch` äger söktillstånd, tokenförnyelse, avbrytning och
resultatvisning. Sökfältet och `RestaurantCard` återanvänds. Kortet har
endast kompletterats med en lista över matchande maträtter och priser.

## Inloggning och användarbeteende

Frontend kräver befintlig Keycloak-inloggning före sökning, förnyar token
vid behov och skickar `Authorization: Bearer …` i båda anropen. Backendens
befintliga säkerhets- och CORS-regler har inte ändrats. Att läsendpoints
kan vara öppna enligt befintliga backendregler ändras inte av frontendkravet.

Tomma sökningar gör inga anrop. Pågående sökning annonseras med ett
statusmeddelande. Ändrad eller rensad text avbryter föregående sökning,
och sena svar ersätter inte nyare tillstånd. Anrop har 15 sekunders timeout.
Nätverksfel, oväntade svar och HTTP-fel visas som meddelanden. Om ett av
de två anropen misslyckas visas fel i stället för ett ofullständigt resultat.
Sök igen med Enter eller sökknappen för att försöka på nytt.

Visa mer öppnar den valda restaurangens tillgängliga adress, stad och
eventuella webbplats under resultaten. Webbadresser måste använda HTTP(S).
Fokus flyttas till informationen och återgår till knappen när den stängs.
Ingen ny router, dashboard eller separat detaljsida har införts.

## Vilka uppgifter finns faktiskt?

Den lokala databasens tabeller och projektets SQL, entiteter och DTO:er
saknar restaurangbilder, betyg, recensionsantal och avstånd. Bilder visas
därför med kortets neutrala ”Bild saknas”. Inga externa bilder har hämtats.
Kortets befintliga stöd för verkliga bildadresser och bildfel är kvar.

Pris finns per maträtt och visas med högst två decimaler. API:et anger
ingen valuta, så ingen valuta eller restaurangprisnivå uppskattas. Saknade
priser utelämnas; betyg och prisnivå fortsätter att markeras som saknade.

Demonstrationskomponenten och illustrationen finns kvar för separat
komponentutveckling men importeras inte längre av startsidan. Testdata
kan inte hamna i den riktiga sökvägen.

## Lokal databas och verifiering 2026-11-16

Efter uttryckligt godkännande kontrollerades Compose-etiketterna, som
pekar på `C:\git\java25-08-proj-01g\docker-compose.yml`, och tjänstens
anslutning till `jdbc:mysql://localhost:3307/craveit`. Databasen var tom.
En säkerhetskopia togs före ändringar och sparades i agentens `artifacts`
utanför Git-projektet samt i containern som `/tmp/craveit-before-search-import.sql`.

Restaurant Service byggdes med installerad Java 25 och startades med
befintlig konfiguration. Befintligt `ddl-auto: update` lade till
`category`, `website` och `description`; ingen data raderades. Därefter
importerades projektets befintliga Stockholm- och Uppsala-SQL med en
kontroll att tabellerna fortfarande var tomma. SQL-filerna innehåller
UPDATE-satser och ska inte återimporteras utan ny granskning om egna data
har tillkommit. De ändrades inte.

Efter import: **89 restauranger** (47 Stockholm, 42 Uppsala) och **3 183
maträtter**. Livekontroll av API och frontendens sammanfogning gav:

| Sökning | Restaurangträffar | Matchande maträtter |
| --- | ---: | ---: |
| Riche / RICHE | 1 | 1 |
| Hamburgare | 8 | 5 |
| Pizza / PIZZA | 8 | 15 |
| Sushi | 9 | 60 |
| Italienskt | 6 | 0 |
| Margherita | 8 | 10 |
| zzzz-no-match-123 | 0 | 0 |

Fler restaurangträffar än maträttsträffar kan förekomma eftersom namn och
mattyp också matchas. Livekontrollerna använde befintliga läsendpoints;
en verklig inloggad webbläsarsession återstår att bekräfta manuellt.

## Starta och testa

1. Starta befintliga beroenden från projektroten med
   `docker compose up -d mysql keycloak`. Importera inte SQL igen; data
   finns nu i den lokala volymen.
2. Starta Restaurant Service med Java 25 i IDE:n och befintlig `.env`.
   API kör normalt på http://localhost:8080. Tjänsten är redan startad
   under denna implementation. Vid start från annan arbetskatalog måste
   befintliga miljövariabler eller rätt `.env` finnas tillgängliga.
3. Kör `npm.cmd run dev` från `frontend` vid behov och öppna
   http://localhost:5173. Alternativ API-bas anges med befintlig
   `VITE_RESTAURANT_API_URL`.
4. Logga in med ditt befintliga Keycloak-konto och sök på exemplen ovan.
   Kontrollera de riktiga restaurangnamnen, maträtterna och priserna.
5. Prova tom text, rensning med knapp och Escape, upprepade snabba
   sökningar och en okänd sökterm. Gamla resultat ska inte återkomma.
6. Prova Visa mer med tangentbordet och kontrollera adress/vald restaurang.
7. Kontrollera Dark, Light och System vid 375 och 1280 px samt 200 % zoom.
8. Testa nätverksfel med webbläsarens Offline-läge. Testa utgången session
   och återinloggning utan att ändra Keycloak-konfigurationen.

Automatiska kontroller:

```powershell
cd frontend
npm.cmd test
npm.cmd run lint
npm.cmd run build
```

Tematester, korttester och söktester körs även av befintligt `npm test` i
CI. Sök-API-anropen mockas i enhetstesterna; separat livekontroll gjordes
mot den lokala databasen. Befintliga backendtester passerade vid byggandet
av tjänsten. Verklig webbläsarinteraktion och visuell layout är inte
automatiskt verifierade.

## Separata ärenden

- Samordna med Anna om CRAVE-32/CRAVE-37 finns i en ännu inte tillgänglig
  branch, så att en senare merge återanvänder samma integration.
- Lägg restaurangsökning inklusive mattyp och paginering i backend när
  datasetet växer; nu hämtas hela restauranglistan per sökning.
- Lägg till verifierade restaurangbilder i databas, entitet och DTO.
- Bestäm valuta i API-kontraktet samt datakällor för betyg/recensioner om
  dessa uppgifter ska visas. Avstånd kräver ett separat överenskommet flöde.
