# Förvaltningsplan

Planen beskriver hur CraveIt förvaltas efter överlämningen: vem som gör vad, hur ett ärende hanteras och hur en ändring når produktion. Hur systemet byggs, startas och konfigureras står i [överlämningsdokumentationen](overlamning.md) och i respektive tjänsts README.

## Förvaltningsorganisation

| Roll | Ansvar |
| --- | --- |
| Beställare | Äger produkten. Skickar in felrapporter och ändringsönskemål, godkänner större ändringar och godkänner det som är klart. |
| Product Owner | Tar emot ärenden, registrerar dem i Jira, klassar och prioriterar dem tillsammans med beställaren och håller ordning på backloggen. |
| Scrum Master | Ser till att ärendeprocessen följs och leder sprintens möten. |
| Utvecklare | Åtgärdar ärenden, skriver tester, granskar varandras pull requests, släpper ändringarna och sköter driften. |

Alla utvecklare kan ta ett ärende. Den som åtgärdar ett ärende får inte själv godkänna sin pull request.

## Ärendeprocess

1. **Registrera.** Beställaren skickar in en felrapport eller ett ändringsönskemål. Product Owner skapar ett ärende i Jira-projektet CRAVE. Ärendet beskriver vad som är fel eller vad som önskas, och hur felet kan återskapas.
2. **Klassa.** Product Owner ger ärendet en av fyra klasser:
   - **Korrigerande:** rättar ett fel i systemet.
   - **Anpassande:** anpassar systemet till en ändrad omgivning, till exempel en ny version eller en ny driftmiljö.
   - **Förbättrande:** förbättrar eller lägger till funktionalitet på beställarens önskemål.
   - **Förebyggande:** förhindrar framtida fel, till exempel att betala av teknisk skuld eller lägga till tester.
3. **Prioritera.** Product Owner prioriterar ärendet tillsammans med beställaren:
   - **Hög:** systemet eller ett huvudflöde fungerar inte, eller det finns en säkerhetsrisk.
   - **Medel:** systemet fungerar, men en funktion ger fel resultat eller är svår att använda.
   - **Låg:** kosmetiska fel och önskemål som kan vänta.
4. **Åtgärda.** Ärendet läggs i sprinten och en utvecklare tar det. Ärendet flyttas genom tavlan: To Do, In Progress, Verify (In review) och Done. Arbetet följer vår [Definition of Done](definition_of_done.md).
5. **Släppa.** Utvecklaren som åtgärdat ärendet släpper ändringen enligt avsnittet *Från ändring till produktion* nedan.
6. **Stänga.** Product Owner sätter ärendet till Done i Jira, uppdaterar ärendeloggen och meddelar beställaren att ändringen är släppt. Beställaren godkänner ändringen.

## Ärendelogg

| Ärende | Klass | Prioritet | Status | Release |
| --- | --- | --- | --- | --- |
| CRAVE-80: Användaren ska kunna välja mellan dark mode, light mode och datorns inställning. | Förbättrande | Låg | Done | PR #25, 2026-11-12 |
| Restaurant Service visade inte grön status för alla användare. Orsaken var ett VPN hos användaren, inte ett fel i systemet. | Korrigerande | Hög | Stängd utan ändring | – |
| Användaren ska kunna skriva en hel mening i sökfältet. Gruppen motiverade för beställaren varför stegflödet med stad och budget behålls. | Förbättrande | Medel | Stängd utan ändring | – |

Klass: korrigerande, anpassande, förbättrande eller förebyggande.

Release: pull requesten som släppte ändringen och datum för merge till `main`.

## Teknisk skuld

| Skuld | Konsekvens | Prioritet | Åtgärdad |
| --- | --- | --- | --- |
| Databasen saknar migreringsverktyg. Tabellerna skapas av Hibernate (`ddl-auto: update`) och data läses in med SQL-filer för hand. | Ändringar i databasen måste göras manuellt i produktion, och miljöerna kan skilja sig åt. | Medel | Nej |
| AI Recommendation Service har egna kopior av Restaurant Services DTO:er (`RestaurantSearchResponse`, `DishSearchResponse`). | Ändras ett fält i Restaurant Service måste kopian ändras för hand. Det hände med `imageUrl`, som fick läggas till i en egen ändring (CRAVE-120). | Låg | Nej |
| Frontend renderas inte om Keycloak inte går att nå vid start. | Även gäster, som inte behöver logga in, kan inte använda tjänsten. | Hög | Nej |
| CI-filen använder olika versioner av samma GitHub Actions (`checkout@v7` och `checkout@v4`). | Svårare att underhålla och uppdatera pipelinen. | Låg | Nej |
| Bildlänkar finns på två ställen: i databasen och hårdkodade i frontend (`imageSupport.ts`). Frontend väljer i första hand de hårdkodade bilderna. | En bild som byts i databasen syns inte alltid i resultatkorten, och samma länkar måste underhållas på två ställen. | Låg | Nej |
| Rollback-processen är inte testad. | Vid ett fel i produktion vet vi inte säkert att återställningen fungerar som tänkt. | Medel | Nej |

## Från ändring till produktion

1. **Ärende.** Varje ändring börjar som ett ärende i Jira.
2. **Branch.** Utvecklaren skapar en branch från `main` med ärendenumret i namnet, till exempel `fix/CRAVE-120-kort-beskrivning`.
3. **Pull request.** Ändringen skickas som en pull request mot `main` och fyller i PR-mallen med Jira-numret och hur ändringen testades.
4. **CI.** GitHub Actions bygger och testar Restaurant Service och AI Recommendation Service, kör lint, test och bygge av frontend och bygger Dockerbilderna. CI måste vara grön innan merge.
5. **Granskning.** Minst en annan utvecklare granskar och godkänner pull requesten. Därefter mergas den till `main`.
6. **Driftsättning.** Frontend, Restaurant Service och AI Recommendation Service driftsätts automatiskt på Render när en pull request mergas till `main`. Ingen behöver driftsätta manuellt.
7. **Databasändringar.** SQL-filer körs inte automatiskt. En utvecklare med åtkomst till Railway kör dem manuellt mot MySQL, till exempel genom att ansluta med DataGrip och köra skriptet. Skriptet körs efter att Restaurant Service har driftsatts, eftersom Hibernate då skapar eventuella nya kolumner.
8. **Kontroll i produktion.** Efter driftsättningen kontrolleras att båda Java-tjänsterna svarar på `GET /health` och att en sökning fungerar i den driftsatta frontenden.
9. **Om något går fel.** I första hand görs en revert av pull requesten på GitHub. Då återställs `main`, och Render driftsätter den tidigare versionen automatiskt. Behöver tjänsten återställas snabbt görs en rollback direkt i Render. Då måste automatisk driftsättning aktiveras igen när felet är åtgärdat. Ändringar i databasen återställs inte av något av alternativen och måste återställas separat.