import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { registerHooks } from 'node:module'
import { test } from 'node:test'
import { createElement } from 'react'
import { renderToStaticMarkup } from 'react-dom/server'
import { fileURLToPath } from 'node:url'
import { transformWithOxc } from 'vite'

// Node kan inte läsa JSX eller CSS direkt. Använd projektets befintliga
// Vite-transformering för att testa den riktiga komponentens HTML.
const componentUrl = new URL('../src/components/RestaurantCard.tsx', import.meta.url)
const { code } = await transformWithOxc(
    readFileSync(componentUrl, 'utf8'),
    fileURLToPath(componentUrl),
    { jsx: { runtime: 'automatic' } },
)
registerHooks({
    load(url, context, nextLoad) {
        if (url.endsWith('.css')) {
            return { format: 'module', source: 'export {}', shortCircuit: true }
        }
        if (url === componentUrl.href) {
            return { format: 'module', source: code, shortCircuit: true }
        }
        return nextLoad(url, context)
    },
})

const { default: RestaurantCard } = await import('../src/components/RestaurantCard.tsx')
const base = { id: 1, name: 'Testrestaurangen', category: 'Italienskt' }
const render = restaurant => renderToStaticMarkup(createElement(RestaurantCard, {
    restaurant,
    onShowDetails: () => {},
}))

test('card displays supplied restaurant data with explicit units and rating scale', () => {
    const html = render({ ...base, priceLevel: 'Mellan', rating: 4.3, reviewCount: 128, distanceMeters: 1200 })
    for (const text of ['Testrestaurangen', 'Italienskt', 'Mellan', '4,3 av 5', '128', '1,2 km']) {
        assert.ok(html.includes(text), text)
    }
})

test('current backend DTO works directly without invented enrichment data', () => {
    const html = render({ ...base, city: 'Uppsala', address: 'Testgatan', website: null })
    assert.doesNotMatch(html, /Prisuppgift saknas|Prisnivå/)
    assert.match(html, /Betyg saknas/)
    assert.match(html, /Bild saknas/)
    assert.doesNotMatch(html, /av 5|Recensioner|Avstånd|<img/)
})

test('null and blank values use honest fallbacks', () => {
    const html = render({ ...base, category: ' ', priceLevel: null, rating: null, reviewCount: null, distanceMeters: null, imageUrl: ' ' })
    assert.match(html, /Mattyp saknas/)
    assert.doesNotMatch(html, /Prisuppgift saknas|Prisnivå/)
    assert.match(html, /Betyg saknas/)
    assert.match(html, /Bild saknas/)
    assert.doesNotMatch(html, /Recensioner|Avstånd|<img/)
})

test('zero is valid for rating, review count and distance', () => {
    const html = render({ ...base, rating: 0, reviewCount: 0, distanceMeters: 0 })
    assert.match(html, /0 av 5/)
    assert.match(html, /<dt>Recensioner<\/dt><dd>0<\/dd>/)
    assert.match(html, /0 m/)
})

test('invalid numeric values are never displayed as real information', () => {
    for (const values of [
        { rating: -1, reviewCount: -1, distanceMeters: -1 },
        { rating: 6, reviewCount: 1.5, distanceMeters: Infinity },
        { rating: NaN, reviewCount: Infinity, distanceMeters: NaN },
    ]) {
        const html = render({ ...base, ...values })
        assert.match(html, /Betyg saknas/)
        assert.doesNotMatch(html, /av 5|Recensioner|Avstånd|NaN|Infinity/)
    }
})

test('short distances use meters, longer distances use kilometers', () => {
    assert.match(render({ ...base, distanceMeters: 850 }), /850 m/)
    assert.match(render({ ...base, distanceMeters: 1000 }), /1 km/)
})

test('provided image has alternative text and lazy loading', () => {
    const html = render({ ...base, imageUrl: '/example.jpg', imageAlt: 'Restaurangens entré' })
    assert.match(html, /src="\/example.jpg"/)
    assert.match(html, /alt="Restaurangens entré"/)
    assert.match(html, /loading="lazy"/)
    assert.doesNotMatch(html, /Bild saknas/)
    assert.match(render({ ...base, imageUrl: '/example.jpg' }), /alt="Bild av Testrestaurangen"/)
})

test('card has a labelled article and native button named for the restaurant', () => {
    const html = render(base)
    const titleId = html.match(/aria-labelledby="([^"]+)"/)[1]
    assert.ok(html.includes(`<h3 id="${titleId}">Testrestaurangen</h3>`))
    assert.match(html, /<button type="button"/)
    assert.match(html, /Visa mer/)
    assert.match(html, /om Testrestaurangen/)
})

test('untrusted restaurant text is escaped', () => {
    const html = render({ ...base, name: '<script>alert(1)</script>', category: '<b>Mat</b>' })
    assert.doesNotMatch(html, /<script>|<b>Mat/)
    assert.match(html, /&lt;script&gt;/)
    assert.match(html, /&lt;b&gt;Mat&lt;\/b&gt;/)
})

test('matching dishes show actual prices with cents and keep missing prices absent', () => {
    const html = render({ ...base, matchedDishes: [
        { id: 10, name: 'Pizza', price: 125.25 },
        { id: 11, name: 'Sallad', price: null },
        { id: 12, name: 'Tillbehör', price: 0 },
    ] })
    assert.match(html, /Maträtter/)
    assert.match(html, /Pizza/)
    assert.match(html, /Pris: 125,25/)
    assert.match(html, /Sallad/)
    assert.match(html, /Pris: 0/)
    assert.equal((html.match(/Pris: /g) ?? []).length, 2)
})

test('a restaurant-only match does not invent matching dishes', () => {
    assert.doesNotMatch(render({ ...base, matchedDishes: [] }), /Maträtter/)
})

 test('card caps dishes at three in API order and does not imply unavailable details', () => {
    const html = renderToStaticMarkup(createElement(RestaurantCard, { restaurant: { ...base, rating: 4.6, matchedDishes: [1,2,3,4].map(id => ({id, name: 'Rätt-' + id, price: 100 + id})) } }))
    assert.match(html, /4,6 av 5/)
    assert.match(html, /Pris: 101/)
    assert.doesNotMatch(html, /Rätt-4|Visa mer|Prisuppgift saknas/)
    assert.equal((html.match(/<li>/g) ?? []).length, 3)
 })
