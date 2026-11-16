# CRAVE-31 – resultatkort

Efter CRAVE-92 visas riktiga sökresultat på startsidan i dessa kort.
Demonstrationskomponenten finns kvar men visas inte där. Se
[SEARCH.md](SEARCH.md) för aktuella startinstruktioner och API-kopplingen.
Beskrivningen av demonstrationen nedan avser det ursprungliga CRAVE-31-läget.

## Visa demonstrationen

Starta befintlig Keycloak från projektroten om den inte redan körs:

```powershell
docker compose up -d keycloak
cd frontend
npm.cmd ci
npm.cmd run dev
```

Öppna Vites adress, normalt http://localhost:5173. Under sökfältet och
matillustrationerna finns **Resultatkort – demonstration** med två tydligt
fiktiva restauranger. Första kortet visar alla visningsfält och en lokal
exempelillustration. Det andra visar hur saknade uppgifter hanteras.
Sökningen påverkar inte demon. Knappen Visa mer visar vilket exempel som
valts; ingen riktig detaljvy eller navigering implementeras här.

Appens befintliga uppstart väntar på Keycloak på port 8180. Restaurang-
och AI-tjänsterna behövs inte för demonstrationen.

## Återanvändning i CRAVE-32

Komponenten är `src/components/RestaurantCard.tsx`. Dess props är:

```tsx
type RestaurantCardProps = {
    restaurant: RestaurantCardData
    onShowDetails: (restaurant: RestaurantCardData) => void
}
```

`src/types/restaurant.ts` innehåller `RestaurantResponse`, som speglar
backendens befintliga Java-record: `id`, `name`, `city`, `address`,
`category` och `website`. Ett sådant objekt passar direkt i kortet:

```tsx
import RestaurantCard from './components/RestaurantCard'
import type { RestaurantResponse } from './types/restaurant'

// Data och eventuell navigering ägs av föräldern i CRAVE-32.
function RestaurantResults({ restaurants, onSelect }: {
    restaurants: RestaurantResponse[]
    onSelect: (id: number) => void
}) {
    return restaurants.map(restaurant => (
        <RestaurantCard
            key={restaurant.id}
            restaurant={restaurant}
            onShowDetails={selected => onSelect(selected.id)}
        />
    ))
}
```

Följande extra fält är **endast valfria visningsfält**, inte påståenden om
vad backend returnerar idag:

| Fält | Typ och betydelse |
| --- | --- |
| `priceLevel` | Text, exempelvis en prisnivå som bestämts av datakällan. Ingen egen prisskala antas. |
| `rating` | Ändligt tal från 0 till 5. |
| `reviewCount` | Icke-negativt säkert heltal. Visas oberoende av om betyg finns. |
| `distanceMeters` | Ändligt, icke-negativt tal i meter. Kortet visar m eller km. |
| `imageUrl` | Bildadress. Ingen nätverksbegäran görs när adress saknas. |
| `imageAlt` | Beskrivande alternativtext. Annars används restaurangens namn. |

Alla tillåter `null` eller att fältet utelämnas. Endast `id` och `name`
krävs. Mattypen använder backendens `category`, utan namnbyte eller adapter.
Kortet visar ”Mattyp saknas”, ”Prisuppgift saknas”, ”Betyg saknas” och
”Bild saknas” där det behövs. Saknat eller ogiltigt avstånd/recensionsantal
utelämnas. Nollvärden behålls. En bild som inte kan laddas ersätts med
”Bild saknas”. Inga betyg, priser eller avstånd uppskattas.

Kortet äger ingen hämtning, filtrering, autentisering eller navigering.
Det använder ett `article`, en `h3`, en beskrivningslista och en vanlig
tangentbordsåtkomlig knapp med restaurangnamnet i dess tillgängliga namn.
Föräldern bör ha en `h2` över resultatgruppen. Samtliga kortfärger kommer
från projektets befintliga temavariabler och följer Dark, Light och System.

Ta bort `RestaurantCardDemo` och dess import från `App.tsx` när den riktiga
resultatvyn finns. Testdata är isolerade i `RestaurantCardDemo.tsx`, och
exempelbilden ligger i `public/demo-restaurant.svg`.

## Kontroller

```powershell
npm.cmd test
npm.cmd run lint
npm.cmd run build
```

21 tester passerar: nio renderingstester för kortet samt tolv befintliga
tema- och kontrasttester. Korttesterna använder Reacts serverrendering och
projektets befintliga Vite-transformering för TSX, utan nya beroenden.
Det vanliga `npm test` inkluderar dem även i befintlig GitHub Actions.

Verklig webbläsarinteraktion och visuell layout är inte automatiskt
verifierade. Kontrollera manuellt:

1. Byt mellan Dark, Light och System. Kontrollera text, bildyta och knappar.
2. Prova 320, 375 och 1280 px bredd samt 200 % zoom. Kort ska rymmas och
   staplas på smal skärm. Långa namn ska radbrytas utan att döljas.
3. Tabba till varje Visa mer-knapp. Kontrollera fokusmarkeringen och att
   Enter och mellanslag uppdaterar statusmeddelandet med rätt restaurang.
4. Kontrollera att första kortet visar exempelbilden och det andra en
   tydlig platshållare. Blockera `demo-restaurant.svg` i utvecklarverktygen
   och ladda om för att kontrollera att även bildfel ger platshållaren.
5. Prova sökfältet, rensning och temaväljaren så att befintligt beteende
   finns kvar. Kortdemon ska inte framstå som resultat av en sökning.

Backend saknar i dag pris, betyg, recensionsantal, avstånd och bilder.
Datakällor och API-stöd för dessa behöver avtalas separat om de ska visas
med riktiga värden. Backendkopplingen hör till CRAVE-32.
