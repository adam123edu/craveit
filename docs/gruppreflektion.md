# Gruppreflektion

Uppdateras i slutet av varje retrospektiv. Lägg den nya sprinten överst.

## Sprint 4 (2026-12-01)

**Scrum Master:** Adam Chartoi\
**Sprintmål:** Skriva dokumentation, implementera bilder och få en lyckad sökning med AI.\
**Nådde vi sprintmålet?** Ja.

### Det som gick bra

- Samarbetet och kommunikationen fungerade bra trots att vi hade olika scheman.
- Vi uppnådde sprintmålet och kunde visa en fungerande applikation med både gästsökning och AI-rekommendationer.
- Vi förberedde och testade demonstrationen i förväg, vilket gjorde att avstämningen med beställaren gick smidigt.
- Vi rättade buggar, implementerade bilder och arbetade med att färdigställa dokumentationen.

### Det som gick dåligt

- Flera Pull Requests väntade länge på granskning och alla hann inte mergas före avstämningen.
- Vissa buggar upptäcktes sent när vi testade systemet i produktion.
- Vi upptäckte att gästsökningen inte använder allergivalen trots att dessa finns i gränssnittet.
- Vi hade missat att registrera story points på vissa tickets. Detta justerades mot slutet av sprinten, vilket påverkade vårt burndown chart.

### Det beställaren sa vid avstämningen

- Vi motiverade varför vi valt ett stegvis sökflöde med knappar för stad och budget istället för den ursprungliga lösningen.
- Beställaren bad oss söka på en dejtkväll där användaren ville göra ett gott intryck. Trots att detta låg utanför produktens huvudsakliga användningsområde gav AI\:n relevanta rekommendationer med motiveringar.
- Inga nya önskemål tillkom.

### Åtgärder till nästa sprint

Eftersom detta var vår sista sprint gäller åtgärderna inför slutredovisningen.

| Åtgärd | Ansvarig |
| --- | --- |
| Kontrollera kvarstående Pull Requests och säkerställa att slutversionen är redo för överlämning. | Samtliga |
| Sammanställa projektets resultat, budget och erfarenheter inför slutredovisningen. | Gruppen |
| Genomföra en gemensam genomgång av presentationen och demonstrationen. | Samtliga |
| Säkerställa att dokumentationen beskriver systemets kända begränsningar och fortsatta underhållsbehov. | Gruppen |

### Följde vi upp förra sprintens åtgärder?

- Motivera förändringen av produktvisionen: Gjord. Vi förklarade fördelarna med vårt sökflöde för beställaren.
- Förbättra hanteringen av kostval: Gjord. Problemet med vegetariska rekommendationer åtgärdades.
- Ha bättre kontroll över AI-credits: Gjord. Vi var mer sparsamma med våra förfrågningar och förberedde demonstrationen.
- Förbättra testning och stabilitet: Delvis gjord. Vissa buggar upptäcktes fortfarande sent.
- Fortsätta med tydlig kommunikation och effektiv arbetsfördelning: Gjord.

---

## Sprint 3 (2026-11-24)

**Scrum Master:** Anna Chulkova\
**Sprintmål:** Få ett fungerande sökflöde med intelligenta restaurangrekommendationer, en driftsatt AI-tjänst och en färdig frontend.\
**Nådde vi sprintmålet?** Ja.

### Det som gick bra

- Samarbetet och kommunikationen inom gruppen har förbättrats avsevärt jämfört med tidigare sprintar.
- Vi lägger mindre tid på långa diskussioner och har blivit bättre på att fatta gemensamma beslut och fördela arbetsuppgifter.
- Vi lyckades implementera och driftsätta AI-tjänsten samt koppla ihop frontend, backend och AI till ett fungerande sökflöde.
- När problem uppstod kunde vi diskutera dem och hitta lösningar tillsammans.
- Vi har fått en bättre förståelse för hur våra tekniska beslut påverkar både användarupplevelsen och beställarens kostnader.

### Det som gick dåligt

- Vi underskattade hur många credits AI-tjänsten förbrukar. Under ett gruppmöte användes cirka 65 000 credits för endast åtta förfrågningar.
- Våra gratiscredits tog slut under demonstrationen.
- Vi upptäckte problem med hur allergener och kostval hanterades i AI-prompten.
- Databasen saknar fullständiga ingredienslistor och allergeninformation, vilket innebär att vi inte kan garantera allergenfria rekommendationer.
- Vi kunde inte tillräckligt tydligt motivera för beställaren varför vi hade avvikit från den ursprungliga produktvisionen.

### Det beställaren sa vid avstämningen

- Beställaren uppmärksammade att vårt stegvisa sökflöde skiljer sig från den ursprungliga produktvisionen, där användaren skulle kunna skriva en hel mening.
- Efter avstämningen förtydligade beställaren att vi kunde behålla vår lösning om vi kunde motivera varför den var ett bättre alternativ.
- Vi ser fördelar med vår lösning eftersom filtreringen blir mer förutsägbar, användaren enklare kan göra sina val och vi kan begränsa mängden information som skickas till AI-tjänsten.

### Åtgärder till nästa sprint

| Åtgärd | Ansvarig |
| --- | --- |
| Förbereda en gemensam motivering till varför vi ändrat det ursprungliga sökflödet, med fokus på kundnytta och kostnader. | Gruppen |
| Registrera upptäckta buggar i Jira och prioritera korrigerande underhåll. | Samtliga |
| Begränsa onödiga AI-anrop och kontrollera tillgängliga credits inför nästa demonstration. | Samtliga |
| Testa hela sökflödet i den driftsatta applikationen före nästa kundavstämning. | Samtliga |
| Fördela återstående underhålls- och dokumentationsuppgifter vid sprintplaneringen. | Adam |

### Följde vi upp förra sprintens åtgärder?

- Arbeta mer vertikalt och minska beroenden: Delvis gjord. Samarbetet och arbetsfördelningen förbättrades.
- Förtydliga tickets när förutsättningarna förändras: Delvis gjord. Vi blev bättre på att anpassa och prioritera arbetet, men har fortfarande förbättringsmöjligheter.
- Göra mer realistiska tidsuppskattningar: Delvis gjord. Vi blev bättre på att prioritera, men underskattade fortfarande vissa tekniska utmaningar.
- Koppla ihop befintliga funktioner till ett fungerande sökflöde: Gjord.

---

## Sprint 2 (2026-11-17)

**Scrum Master:** Catherine Peralta\
**Sprintmål:** Få en fungerande grundversion av CraveIT med grön online-status för Restaurant Service, möjlighet att växla mellan olika teman samt inloggning och ett första utkast av användarens dashboard.\
**Nådde vi sprintmålet?** Ja.

### Det som gick bra

- Vi har fått en gemensam bild av hur CraveIT ska se ut och fungera.
- Vi uppnådde sprintmålet och fick samtliga tjänster driftsatta.
- Utöver sprintmålet fick vi även seed data på plats och skapade ett första fungerande sökfält.
- Vi har kommit framåt med frontend och fått flera viktiga grundfunktioner på plats.
- Vi har fortsatt med en tydligare fördelning av arbetsuppgifter och ansvar.

### Det som gick dåligt

- Vissa arbetsuppgifter blockerade andra gruppmedlemmar, vilket påverkade arbetstakten.
- Vi underskattade hur svårt det skulle vara att arbeta vertikalt innan grundfunktionerna var på plats.
- Vi var fortfarande för optimistiska i vår tidsplanering.
- Under sprintens gång behövde vi omprioritera och lägga till arbetsuppgifter.

### Det beställaren sa vid avstämningen

- Beställaren ville framför allt se en fungerande helhet med intelligenta rekommendationer.
- Inför nästa sprint behövde vi implementera och driftsätta AI-tjänsten, färdigställa frontend och få hela sökflödet att fungera.
- Fokus skulle ligga på att användaren kan välja stad och budget samt få relevanta restaurangrekommendationer.

### Åtgärder till nästa sprint

| Åtgärd | Ansvarig |
| --- | --- |
| Identifiera beroenden mellan tickets redan under sprintplaneringen för att undvika att gruppmedlemmar blockerar varandra. | Gruppen |
| Lyfta blockerande arbetsuppgifter under Daily Scrum så att gruppen snabbt kan hitta en lösning. | Samtliga |
| Utgå från föregående sprinters resultat när vi uppskattar hur mycket arbete vi hinner med. | Gruppen |
| Uppdatera tickets och story points i Jira när arbetsuppgifter förändras eller tillkommer. | Respektive Developer |
| Prioritera integrationen mellan frontend, backend och AI framför ytterligare funktionalitet. | Gruppen |

### Följde vi upp förra sprintens åtgärder?

- Tydligare ansvarsfördelning: Gjord. Vi fortsatte att fördela arbetsuppgifter och ansvar.
- Effektivare möten: Delvis gjord. Vi hade fortfarande förbättringsmöjligheter.
- Mer realistisk planering: Delvis gjord. Vi var fortfarande för optimistiska i våra uppskattningar.

---

## Sprint 1 (2026-11-10)

**Scrum Master:** Gabriel Quinones\
**Sprintmål:** En användare ska kunna logga in på CraveIT och komma till en enkel dashboard utifrån sin roll.\
**Nådde vi sprintmålet?** Ja.

### Det som gick bra

- Vi har nu äntligen kommit igång med utvecklingen. Allas ambition är hög och teamandan är bra.
- Vi har många bra diskussioner och ett gemensamt mål som vi arbetar mot.
- Alla har arbetat på utan större problem och samarbetet har fungerat bra.
- Vi försökte effektivisera mötena genom att sätta tidsgränser, vilket hjälpte till viss del.
- Den största förbättringen var att tydligare bestämma vem som ansvarade för vad.

### Det som gick dåligt

- Vi har inte tidigare arbetat agilt på det här sättet och upplevde en osäkerhet kring Scrum och vad som förväntades av oss under respektive möte.
- Instruktionerna upplevdes som otydliga, vilket ledde till långa diskussioner och möten som drog över tiden.
- Vår ambition var högre än vad vi faktiskt hann med.
- I efterhand insåg vi att vi behövde bli bättre på att uppskatta arbetsmängden och prioritera det viktigaste.

### Det beställaren sa vid avstämningen

- Vi visade en fungerande frontend där användarna kunde logga in via Keycloak och komma till en dashboard utifrån sin roll.
- Beställaren önskade möjlighet att växla mellan light mode, dark mode och systemets egna inställningar.
- Beställaren önskade även att Restaurant Service skulle visa grön online-status för samtliga användare.
- Beställaren gav positiv återkoppling och verkade nöjd med projektets utveckling.

### Åtgärder till nästa sprint

| Åtgärd | Ansvarig |
| --- | --- |
| Förbereda en tydlig agenda och ett syfte inför varje Scrum-möte. | Catherine |
| Hålla oss till mötenas tidsgränser och ta längre tekniska diskussioner separat med berörda gruppmedlemmar. | Samtliga |
| Säkerställa att varje påbörjad ticket har en tydlig ansvarig. | Gruppen |
| Anpassa mängden planerat arbete efter gruppens tillgängliga tid och tidigare resultat. | Gruppen |
| Förtydliga vad som förväntas av respektive roll och Scrum-möte. | Catherine |

### Följde vi upp förra sprintens åtgärder?

- Tydligare mötesstruktur: Delvis gjord. Vi började använda en timer, men mötena drog fortfarande över tiden.
- Effektivare beslut: Delvis gjord. Vi hade fortfarande långa diskussioner.
- Tydligare ansvarsfördelning: Gjord. Vi började tydligare bestämma vem som skulle göra vad.
- Bättre förberedelser inför möten: Uppföljning saknas i retrospektivet.
