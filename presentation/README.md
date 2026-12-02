# CraveIt-slutpresentation

Öppna `index.html` direkt i en webbläsare eller starta en enkel lokal server:

```powershell
cd C:\git\java25-08-proj-01g
python -m http.server 8000 --directory presentation
```

Öppna sedan `http://localhost:8000` i webbläsaren.

Navigera med vänster/höger piltangent, Page Up/Page Down eller mellanslag. Klicka på **Helskärm** eller tryck på `F` för helskärmsläge.

## Lägg till Adams slides

Lägg Adams bildreferenser i `presentation/assets/adam/` och lägg till nya `<section class="slide" data-speaker="Adam">...</section>`-block i `index.html` direkt före placeholder-sliden sist i dokumentet.

Behåll samma klassnamn och HTML-struktur som de befintliga slides för konsekvent 16:9-layout. Om en referensbild ska visas i sin helhet kan en ny sektion använda:

```html
<section class="slide" data-speaker="Adam">
  <header class="slide-header">
    <div class="brand"><span class="brand-mark"></span><strong>CraveIt</strong></div>
    <span class="kicker">AI &amp; DEMONSTRATION</span>
  </header>
  <h1>Rubrik från Adams material</h1>
  <article class="panel adam-reference">
    <img src="assets/adam/adams-filnamn.png" alt="Beskrivning">
  </article>
</section>
```

Bildvisning kan göras skalförändringssäker genom att låta bilden täcka panelens bredd och höjd med `object-fit: contain`.
