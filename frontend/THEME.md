# CRAVE-80 – teman

Temaväljaren i headern erbjuder Dark, Light och System. Första besöket
använder System. Valet sparas under `craveit-theme` i localStorage.
System följer `prefers-color-scheme` direkt när operativsystemets tema
ändras. Ett manuellt Dark- eller Light-val påverkas inte av systemändringar.
Valet synkroniseras också mellan flikar på samma origin.

`src/theme.ts` läser valet och sätter `data-theme="dark"` eller
`data-theme="light"` på HTML-elementet innan Keycloak startar.
`ThemeSelector` prenumererar via Reacts `useSyncExternalStore`.
Ogiltiga sparade värden ger System. Om webbläsaren blockerar localStorage
fungerar valet fortfarande under sessionen, men kan inte sparas.

Alla befintliga komponenter använder färgvariabler från `src/index.css`,
även sökfältet som tidigare alltid hade mörka färger. Framtida vyer bör
återanvända dessa variabler. Ingen dashboard eller separat inloggad vy
finns ännu. Temat omfattar React-appen; Keycloaks egna inloggningssidor
är en separat applikation och har inte ändrats.

## Starta

Från projektroten:

```powershell
docker compose up -d keycloak
cd frontend
npm.cmd ci
npm.cmd run dev
```

Öppna adressen Vite skriver ut, normalt http://localhost:5173.
Appens befintliga uppstart kräver att Keycloak svarar på port 8180.

## Automatiska kontroller

```powershell
npm.cmd run build
npm.cmd run lint
node --test tests/*.test.mjs
```

Tematesterna använder Node 24:s inbyggda TypeScript-stöd och testverktyg;
inga nya beroenden eller ändringar i paketkonfigurationen behövs.
De testar temalogiken med simulerade webbläsar-API:er, inklusive alla
tre sparade val, systemändringar, nekad lagring, ogiltiga sparade värden,
prenumerationer, upprepad initiering och synkning mellan flikar.
Kontrasttester kontrollerar färgvariablernas textkontrast (minst 4,5:1)
och kontrast för fokusmarkeringar och fältkanter (minst 3:1).

## Manuell kontroll i webbläsaren

1. Välj Dark, Light och System. Kontrollera att header, statusbrickor,
   inloggningsknapp, rubrik, sökfält och sidfot ändras utan sidomladdning.
2. Skriv något i sökfältet, byt tema och kontrollera att texten finns kvar.
   Prova Enter, rensningsknappen och Escape efter bytet.
3. Välj Dark och uppdatera sidan. Upprepa med Light och System.
   Kontrollera valt alternativ och localStorage-nyckeln `craveit-theme`.
4. Med System valt, ändra operativsystemets ljusa/mörka tema eller emulera
   `prefers-color-scheme` i webbläsarens utvecklarverktyg. Appen ska följa
   direkt. Upprepa med Dark och Light: manuella val ska ligga kvar.
5. Tabba till Tema och välj med tangentbordets piltangenter. Kontrollera
   synlig fokusmarkering och att väljaren har etiketten Tema i
   webbläsarens tillgänglighetsträd.
6. Kontrollera 320, 375 och 1280 px bredd samt 200 % zoom. Headern ska
   radbrytas och sökfältet ska rymmas utan horisontell rullning.
7. Öppna en andra flik på samma origin och kontrollera att temaval följer
   med. Kontrollera också inloggad startsida om ett testkonto finns.

Webbläsarverktyget kunde inte hitta Chrome under implementationen.
Visuell kontroll, verklig tangentbordsinteraktion och inloggad session
återstår därför att bekräfta manuellt.

Om samma tema ska användas på Keycloaks inloggningssidor behövs ett separat
ärende för Keycloak-tema. Det ingår inte i denna frontenduppgift.
