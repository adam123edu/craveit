import { test } from 'node:test'
import assert from 'node:assert/strict'
import { guestResults, restaurantDetails } from '../src/restaurantViews.ts'

test('guest search sends current query, city and price to existing endpoints', async t => {
    const urls = []
    t.mock.method(globalThis, 'fetch', async url => {
        urls.push(url)
        if (url.includes('/dishes/')) return Response.json([{ id: 5, restaurantId: 2, name: url.includes('pasta') ? 'Pasta' : 'Biff', price: 150 }])
        return Response.json([{ id: 1, name: 'Other', rating: 5 }, { id: 2, name: 'Match', rating: 4 }])
    })
    for (const query of ['pasta', 'biff']) {
        const result = await guestResults({ query, city: 'Stockholm', maxPrice: 200, allergens: [] }, '', new AbortController().signal)
        assert.deepEqual(result.map(r => r.id), [2])
        assert.equal(result[0].matchedDishes[0].name, query === 'pasta' ? 'Pasta' : 'Biff')
    }
    assert.match(urls[0], /city=Stockholm&maxPrice=200/)
    assert.match(urls[1], /dishName=pasta&maxPrice=200/)
    assert.match(urls[3], /dishName=biff&maxPrice=200/)
})

test('details use stable ID and include only that restaurant menu', async t => {
    t.mock.method(globalThis, 'fetch', async url => Response.json(url.endsWith('/2')
        ? { id: 2, name: 'Correct', rating: 4.2 }
        : [{ id: 1, restaurantId: 2, name: 'Pasta', description: 'Description', price: 125 }, { id: 2, restaurantId: 3, name: 'Other', price: 99 }]))
    const result = await restaurantDetails(2, '', new AbortController().signal)
    assert.equal(result.restaurant.rating, 4.2)
    assert.deepEqual(result.dishes.map(d => d.name), ['Pasta'])
})

test('missing restaurant reports a readable error', async t => {
    t.mock.method(globalThis, 'fetch', async () => new Response(null, { status: 404 }))
    await assert.rejects(restaurantDetails(999, '', new AbortController().signal), /finns inte/)
})
