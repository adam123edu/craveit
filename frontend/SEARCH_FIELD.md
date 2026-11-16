# CRAVE-30 – sökfält

Efter CRAVE-92 används sökfältet för riktiga API-resultat på startsidan.
Aktuella start- och testinstruktioner finns i [SEARCH.md](SEARCH.md).
Demonstrationsbeskrivningen nedan dokumenterar CRAVE-30:s ursprungliga läge.

## Starta och prova

Från projektroten, starta befintlig Keycloak om den inte redan körs:

```powershell
docker compose up -d keycloak
cd frontend
npm.cmd ci
npm.cmd run dev
```

Öppna adressen som Vite skriver ut, normalt http://localhost:5173.
Ingen inloggning krävs för sökfältet, men appens befintliga uppstart väntar på
Keycloak på http://localhost:8180 (eller `VITE_KEYCLOAK_URL`). Om sidan inte
visas, kontrollera att Keycloak är startad. Backendtjänsterna behövs inte för
sökdemonstrationen; deras befintliga statusbrickor kan visa offline.

## Funktion och integration

`SearchField` är en styrd komponent med `value`, `onChange` och `onSearch`.
Den kan återanvändas i ett framtida frågesteg utan att vara kopplad till
routing, autentisering eller ett visst API. `onSearch` får trimmad text;
tomma sökningar skickas inte. Texten begränsas till 200 tecken.

Startsidan demonstrerar callbacken med ett statusmeddelande. Inga
sökanrop eller restaurangresultat skapas. Backend har för närvarande
hämtning av alla restauranger och av en restaurang via id, men ingen
textsökning. När sökkontraktet finns kan föräldern koppla callbacken till
API-lagret och hantera laddning, fel och resultat där.

Stilarna ligger i `components/SearchField.css` och är avgränsade till
söksektionen. Efter CRAVE-80 använder färgerna startsidans gemensamma
temavariabler för Dark, Light och System. Se [THEME.md](THEME.md).
Sökfältets beteende, inloggningen och hälsokontrollerna är oförändrade.

## Kontroller

```powershell
npm.cmd run build
npm.cmd run lint
```

Projektet har inget befintligt testkommando eller frontendtestramverk.
Bygg och lint passerade under implementationen. Webbläsarautomationen
kunde inte starta på grund av `uv_os_get_passwd returned ENOMEM`;
följande manuella kontroller återstår därför:

1. Tabba till sökfältet och kontrollera synlig fokusmarkering.
2. Skriv `  Sushi  ` och tryck Enter. Statusen ska visa `Sushi` och förklara
   att sökningen inte är ansluten. Sidan ska inte laddas om.
3. Ändra texten. Föregående sökmeddelande ska försvinna.
4. Tabba till ”Rensa söktexten” och aktivera med Enter eller mellanslag.
   Texten ska rensas och fokus återgå till fältet.
5. Skriv igen och tryck Escape i fältet. Samma rensning ska ske.
6. Kontrollera att tom text och enbart blanksteg inte går att söka på.
7. Prova även Hamburgare, Pizza och Italienskt med sökknappen.
8. Kontrollera vid 375 px och 1280 px bredd samt 200 % zoom att text,
   fokusmarkeringar och knappar ryms. På smal skärm ligger sökknappen
   under fältet. Kontrollera också en söktext med 200 tecken.

Restaurangresultat (CRAVE-31), fullständigt frågeflöde, filter, dashboard
och temaomkoppling ingår inte. Backendens textsökning och kopplingen till
den behöver hanteras separat när API-kontraktet är bestämt.
