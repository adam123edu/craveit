# Sprint 3

**Scrum Master:** Anna Chulkova

**Sprintmål:** Intelligenta rekommendationer.

- Implementera AI i sökningen.
- Driftsätta AI-tjänsten.
- Färdigställa frontend.
- Få hela sökflödet att fungera, inklusive budget, stad och rekommendationer.

**Sprintmålet uppnåddes.**

## Sprint review och avstämning med beställaren

### Vad visade vi?

- En fungerande webbapplikation där frontend, Restaurant Service, AI Recommendation Service och databasen är integrerade.
- Ett färdigt sökflöde där användaren steg för steg kan välja stad, budget och ange sina önskemål.
- Filtrering av stad och budget i backend.
- AI-baserade rekommendationer utifrån användarens sökning och preferenser.
- Möjlighet att ange allergener och kostval.
- Vanlig sökning för besökare utan inloggning och AI-rekommendationer för inloggade användare.
- En driftsatt AI-tjänst som kommunicerar med Restaurant Service.

### Feedback och önskemål från beställaren

Beställaren uppmärksammade att vår nuvarande lösning skiljer sig från den ursprungliga produktvisionen, där användaren skulle kunna skriva en hel mening i sökfältet.

Vi diskuterade varför vi valt ett stegvis sökflöde med knappar och filter i backend.

Efter mötet förtydligade beställaren att vi kan behålla den nuvarande funktionaliteten om vi kan motivera varför den är ett bättre alternativ.

Vi anser att vår lösning är mer användarvänlig eftersom användaren snabbt kan välja stad och budget utan att behöva formulera en lång mening. Samtidigt blir filtreringen mer förutsägbar och vi minskar beroendet av AI.

En annan viktig faktor är kostnaden för AI-tjänsten. Under våra tester upptäckte vi att även enkla förfrågningar förbrukar många credits hos 1min.AI. Genom att hantera stad och budget i backend kan vi begränsa mängden information som behöver skickas till AI:n.

Detta kan göra produkten både enklare att använda och billigare att driva.

## Retrospektiv

### Vad fungerade bra?

- Vi lyckades implementera och driftsätta AI Recommendation Service.
- Vi fick hela sökflödet att fungera och kopplade ihop frontend, backend och AI.
- Samarbetet och kommunikationen inom gruppen har förbättrats mycket jämfört med tidigare sprintar.
- Vi lägger betydligt mindre tid på långa diskussioner och kan fördela arbetsuppgifter snabbare.
- Vi har blivit bättre på att fatta gemensamma beslut och prioritera det viktigaste.
- När problem uppstod kunde vi snabbt diskutera dem och hitta lösningar tillsammans.
- Vi identifierade orsaken till problemet med vegetariska rekommendationer och tog fram en lösning.
- Vi fick en bättre förståelse för hur tekniska beslut påverkar både användarupplevelsen och beställarens kostnader.

### Vad fungerade mindre bra?

- Vi underskattade hur många credits AI-tjänsten förbrukar. Under ett gruppmöte användes cirka 65 000 credits för endast åtta förfrågningar.
- Våra gratiscredits tog slut under demonstrationen, vilket påverkade möjligheten att visa AI-funktionaliteten.
- Vi upptäckte problem med hur allergener och kostval hanterades i AI-prompten. Vegetariskt behandlades som något AI:n skulle undvika, men problemet identifierades och en lösning togs fram.
- Vår databas innehåller inte fullständiga ingredienslistor eller separat allergeninformation för maträtterna. Vi kan därför bara utgå från maträtternas namn och beskrivningar, vilket innebär att vi inte kan garantera att rekommenderade maträtter är fria från allergener.
- Vi kunde inte förklara tillräckligt tydligt för beställaren varför vi hade valt att avvika från den ursprungliga produktvisionen.
- Vi borde ha planerat bättre för begränsningarna hos en extern AI-tjänst, särskilt inför demonstrationen.

### Förbättringar inför Sprint 4

- Bli bättre på att förklara och motivera förändringar i produktens funktionalitet ur beställarens perspektiv.
- Dokumentera varför vi har valt ett stegvis sökflöde och vilka fördelar det ger användaren och beställaren.
- Fortsätta förbättra hanteringen av allergener och kostval samt göra gränssnittet tydligare.
- Testa AI-rekommendationerna och förbättra felhanteringen.
- Ha bättre kontroll över förbrukningen av AI-credits och planera testerna mer effektivt.
- Fortsätta med den förbättrade kommunikationen och den snabba fördelningen av arbetsuppgifter.
- Fokusera på stabilitet, dokumentation och förberedelser inför överlämningen.

**Överlämning till nästa Scrum Master:** De viktigaste funktionerna är nu på plats. Under nästa sprint bör vi prioritera stabilitet, testning, dokumentation och överlämning. Vi behöver också fortsätta vara tydliga med varför vi gör förändringar i produkten och hur dessa skapar värde för användaren och beställaren.
