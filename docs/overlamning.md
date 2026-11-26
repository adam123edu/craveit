# Produktöverlämning – CraveIt

## Systemet i korthet

CraveIt är en webbaserad restaurangsökning för Stockholm och Uppsala. Användaren anger vad den är sugen på, väljer stad och budget och kan ange allergier eller kostval. Resultatvyn visar upp till tre förslag med tillgång till restaurangens meny, priser och betyg.

| Komponent | Funktion |
|---|---|
| Frontend | React, TypeScript och Vite. Visar frågeflöde, resultat, restaurangdetaljer och tjänststatus. |
| Restaurant Service | Java 25 och Spring Boot. Läser restauranger, maträtter och betyg ur MySQL via JPA. |
| AI Recommendation Service | Java 25 och Spring Boot. Hämtar kandidater från Restaurant Service utifrån stad och högsta rättpris. Använder 1min.ai med modellen `gpt-4.1-mini` för att välja restauranger och rätter samt motivera urvalet. Tjänsten sorterar valda restauranger efter betyg. |
| Keycloak | Hanterar inloggning i realmen `craveit` med den publika klienten `craveit-frontend` och PKCE (S256). |

Gäster söker direkt mot Restaurant Service. Fritexten matchas i maträttens namn och träffarna sorteras efter betyg. Inloggade skickar sökkriterierna till AI-tjänsten med en Keycloak-token. Realmen innehåller rollerna `user` och `admin` samt lokala testkonton. AI-endpointen kontrollerar att token är giltig utan krav på en särskild realmroll. Restaurang-API:t har läsendpoints. Administration av restauranger och priser finns ännu inte.

## Bygga och starta

För lokal körning behövs Docker med Compose, JDK 25, Maven samt Node.js 22 (minst 22.22.2) och npm. Compose startar MySQL och Keycloak. Java-tjänsterna och frontend startas separat.

1. Kopiera `.env.example` till `.env` i repositoryts rot och fyll i databasvärdena. Skapa även `restaurant-service/.env` med samma `DB_USERNAME` och `DB_PASSWORD`. För AI-anrop till leverantören anger du `ONEMIN_API_KEY` i `ai-recommendation-service/.env`.
2. Kör `docker compose up -d mysql keycloak` från repositoryts rot. MySQL nås på port 3307 och Keycloak på `http://localhost:8180`. Compose importerar realmen från `keycloak/craveit-realm.json`. Vänta tills MySQL är redo.
3. Kör `mvn spring-boot:run` i `restaurant-service/`. Tjänsten lyssnar på port 8080 och Hibernate skapar eller uppdaterar tabellerna vid start.
4. Importera SQL-filerna från repositoryts rot enligt instruktionen nedan.
5. Kör `mvn spring-boot:run` i `ai-recommendation-service/` i en separat terminal. Tjänsten lyssnar på port 8081. Båda Java-tjänsterna svarar på `GET /health`, vilket kontrollerar om tjänsten svarar.
6. Kör `npm ci` följt av `npm run dev` i `frontend/`. Öppna `http://localhost:5173`. Använd ett lokalt testkonto från realmimporten för att prova AI-flödet.

### Initiera och uppdatera restaurangdata

Compose skapar databasen `craveit` vid första starten av MySQL-volymen. Hibernate skapar tabellerna och SQL-filerna fyller dem med data. Kopiera filerna till containern från repositoryts rot:

```sh
docker cp CraveIT_Stockholm_UPPDATERAD_SLUTGILTIG_v3.sql craveit-mysql:/tmp/stockholm.sql
docker cp CraveIT_Uppsala_UPPDATERAD_SLUTGILTIG_v3.sql craveit-mysql:/tmp/uppsala.sql
docker cp CraveIT_restaurant_ratings.sql craveit-mysql:/tmp/ratings.sql
docker compose exec mysql mysql -u root -p craveit
```

Ange lokalt rootlösenord när klienten frågar. Kör sedan i MySQL-klienten:

```sql
SOURCE /tmp/stockholm.sql;
SOURCE /tmp/uppsala.sql;
SOURCE /tmp/ratings.sql;
```

Stadsfilerna lägger till eller uppdaterar restauranger och rätter med namn som del av matchningen. Betygsfilen uppdaterar befintliga restauranger efter namn och stad och innehåller fiktiva testbetyg. Kör om relevanta importer efter att SQL-filerna ändrats. MySQL-volymen bevarar datat mellan omstarter. Om du ändrar inloggningsuppgifterna i `.env` efter att volymen initierats måste kontot också ändras i MySQL.

### Bygg och test

Kör `mvn verify` i respektive Java-tjänsts mapp för att bygga JAR-filen under `target/` och köra testerna. Restaurant Service har ett integrationstest med MySQL via Testcontainers och behöver tillgång till Docker. CI kör även frontendens test, lint och produktionsbygge samt bygger Java-tjänsternas Dockerbilder. Frontendkommandona finns i [frontendens README](../frontend/README.md#test-lint-och-bygge). Ett produktionsbygge av frontend ger statiska filer i `frontend/dist/`.

Compose-konfigurationen är avsedd för lokal utveckling. Sprint 3 dokumenterar en tidigare driftsättning av AI-tjänsten. **Komplettera manuellt** med verifierade driftadresser och åtkomstvägar för den miljö som beställaren ska ta över.

## Miljövariabler och hemligheter

Compose läser rotens `.env`. Spring Boot läser processens miljö eller en valfri `.env` i respektive tjänsts arbetskatalog. Lägg Vite-variabler i `frontend/.env.local` eller i byggmiljön och starta om devservern eller bygg om frontend efter ändringar.

| Variabel | Var den sätts | Användning och standard |
|---|---|---|
| `DB_USERNAME`, `DB_PASSWORD` | Compose och Restaurant Service | MySQL:s applikationskonto och tjänstens anslutning. Krävs lokalt. |
| `DB_ROOT_PASSWORD` | Compose | Initierar MySQL:s rootkonto. Krävs lokalt och används vid import enligt guiden. |
| `DB_URL` | Restaurant Service | JDBC-adress. Standard `jdbc:mysql://localhost:3307/craveit`. |
| `ONEMIN_API_KEY` | AI Recommendation Service | Nyckel till 1min.ai. Krävs för AI-svar från leverantören. Tjänsten kan starta med tom nyckel. |
| `RESTAURANT_SERVICE_URL` | AI Recommendation Service | Basadress till Restaurant Service. Standard `http://localhost:8080`. |
| `KEYCLOAK_ISSUER_URI` | Båda Java-tjänsterna | JWT-utfärdare. Standard `http://localhost:8180/realms/craveit`. Ska matcha tokenens utfärdare. |
| `FRONTEND_URL` | Båda Java-tjänsterna | Tillåten frontend-origin för CORS. Standard `http://localhost:5173`. |
| `PORT` | Respektive Java-tjänst | HTTP-port. Standard 8080 respektive 8081. |
| `VITE_RESTAURANT_API_URL` | Frontend | Restaurant Services basadress för webbläsaren. Standard `http://localhost:8080`. |
| `VITE_AI_API_URL` | Frontend | AI-tjänstens basadress för webbläsaren. AI-anrop använder `http://localhost:8081` som standard. Ange adressen i produktionsbygget även för att visa AI-tjänstens status. |
| `VITE_KEYCLOAK_URL` | Frontend | Keycloaks basadress för webbläsaren, utan realmsökväg. Standard `http://localhost:8180`. |

Compose sätter `KC_BOOTSTRAP_ADMIN_USERNAME` och `KC_BOOTSTRAP_ADMIN_PASSWORD` för den lokala Keycloak-administrationen. Håll databaslösenord, administratörsuppgifter och API-nycklar i lokala miljöfiler eller driftmiljöns hemlighetshantering. Vite-variablerna är publika i frontendbygget. För en annan frontend-origin behöver Keycloaks tillåtna omdirigeringar för in- och utloggning och dess webb-origin uppdateras tillsammans med CORS i backend. Lokal Keycloak-konfiguration använder utvecklingsläge och testkonton.

## Kända fel och begränsningar

- **AI-tjänsten.** Modellen får högst 20 restauranger och 10 rätter per restaurang. Leverantören behöver en giltig nyckel och tillgänglig kvot. Vid leverantörsfel eller upprepat ogiltigt modellformat skickar backend en reservrespons med meddelande. Frontend visar meddelandet och gör en gästsökning. Om AI-tjänsten själv är otillgänglig visar frontend ett sökfel.
- **Allergier och kostval.** AI:n bedömer rätternas namn och beskrivningar. Menydata saknar verifierade ingredienslistor och allergenuppgifter. Om modellen väljer en restaurang utan att ange rätt-ID:n returnerar tjänsten restaurangens rätter från kandidatunderlaget. Gäst- och reservsökningen saknar allergi- och kostfilter. Detaljvyn visar hela den registrerade menyn oavsett val. Kontrollera alltid med restaurangen före beställning.
- **Sökning.** Frågeflödet stöder Stockholm och Uppsala, tar emot upp till 300 tecken fritext och visar högst tre restauranger. Budgeten sätter ett högsta pris per rätt utan att tillämpa intervallets nedre gräns. Gästsökningen matchar den angivna frasen i maträttens namn, vilket kan ge få träffar för längre formuleringar. Betygen från SQL-filen är fiktiva testbetyg.
- **Inloggning.** Om Keycloak-initieringen misslyckas renderas inte frontend, vilket även påverkar gäster.

## Framtida utveckling

- **Allergifiltrering:** Nuvarande AI-lösning utgår från maträtternas namn och beskrivningar, men saknar verifierade ingrediens- och allergenuppgifter. I framtiden vill vi utveckla en mer tillförlitlig allergifiltrering med strukturerad ingrediensdata och tydligare hantering av allergier och kostpreferenser.

- **Utökade administratörsfunktioner:** I framtiden vill vi ge administratörer möjlighet att hantera restauranginformation, menyer, maträtter och priser direkt i applikationen. Detta kräver ett administrationsgränssnitt och tillhörande behörighetsskyddade API-endpoints.

## Kontaktpersoner

- **Product Owner:** Katja Sobredo Litvinova.
- **Roterande Scrum Master:** Gabriel Quinones (sprint 1), Catherine Peralta (sprint 2) och Anna Chulkova (sprint 3), Adam Chartoi (sprint 4).

**Komplettera manuellt** med en bekräftad kontaktväg till projektet och utsedd förvaltningskontakt.
