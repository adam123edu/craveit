# Sprint 4

**Scrum Master:** Adam Chartoi

**Sprintmål:** Rätta buggar, färdigställa dokumentationen och slutgranska projektet inför överlämningen.

**Sprintmålet uppnåddes.**

## Sprint review och avstämning med beställaren

### Vad visade vi?

- Den driftsatta applikationen, både som besökare utan inloggning och som inloggad användare.
- Sökning som besökare, där restauranger och rätter nu visas med bilder.
- AI-rekommendationer för inloggade användare, inklusive kostval och allergier.
- En uppföljning av förra avstämningen, där vi motiverade varför sökflödet med knappar för stad och budget skiljer sig från den ursprungliga produktvisionen.

### Ärenden i förvaltningssprinten

| Ärende | Beskrivning | Klass |
| --- | --- | --- |
| CRAVE-109 | Vegetariskt hanterades som en allergen i AI-prompten och valdes bort | Korrigerande |
| CRAVE-121 | AI-resultaten visade ibland bara tillbehör eller inga rätter, eftersom AI:n bara fick se de billigaste rätterna | Korrigerande |
| Budgetknappar | Knapparna visade ett prisintervall, men systemet filtrerar bara på maxpris | Korrigerande |
| CRAVE-108, 117, 118, 120 | Bilder på restauranger och rätter | Förbättrande |
| CRAVE-102, 104, 105, 107 | README för projektet och tjänsterna samt förvaltningsplan | Förebyggande |

### Feedback och önskemål från beställaren

Beställaren bad oss söka på "en dejtkväll för att göra ett gott intryck". Vår applikation är i första hand byggd för att rekommendera restauranger och rätter utifrån vad användaren är sugen på, så önskemålet låg en bit utanför det systemet är gjort för. Trots det gav AI:n relevanta rekommendationer med en kort motivering som kopplade till önskemålet. Det visade att AI:n tar hänsyn till användarens input även när den inte handlar om en specifik maträtt.

Inga nya önskemål kom in under avstämningen.

## Retrospektiv

### Vad fungerade bra?

- Samarbetet i gruppen har fungerat bra.
- Kommunikationen har fungerat bra, trots att vi har haft olika scheman.
- Vi nådde sprintmålet och kunde visa ett fungerande system med både gästsökning och AI-rekommendationer.
- Vi testade demon i förväg och valde sökningar som gav förutsägbara resultat, vilket gjorde att avstämningen gick smidigt.
- Förra sprintens åtgärder följdes upp: vi motiverade förändringen av produktvisionen för beställaren, rättade hanteringen av kostval och var sparsamma med AI-credits.

### Vad fungerade mindre bra?

- Flera pull requests väntade länge på granskning nära sprintens slut, och alla hann inte mergas före avstämningen.
- Vi upptäckte sent att gästsökningen inte använder allergivalen, trots att användaren kan välja dem i gränssnittet.
- Vissa buggar, som att AI-resultaten saknade rätter, upptäcktes först när vi testade i produktion.

### Förbättringar inför slutredovisningen

- Fördela delarna i slutredovisningen tidigt, så att alla vet vad de ska presentera.
- Öva demon i förväg och använda sökningar som vi vet fungerar.
- Dokumentera kända begränsningar, som att gästsökningen inte använder allergivalen, så att vi kan svara på frågor om dem.

**Överlämning till slutredovisningen:** Systemet är driftsatt och fungerar. Det som återstår är gruppreflektionen, som Catherine skriver, och förberedelserna inför slutredovisningen, där varje person ansvarar för sin del.
