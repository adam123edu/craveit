import assert from 'node:assert/strict'
import { test } from 'node:test'
import { budgets, getRecommendations } from '../src/recommendations.ts'
test('budget mapping and ranked response preserve server order and cap at three', async t => {
    assert.deepEqual([...budgets], [200, 500, 1000, 999999])
    t.mock.method(globalThis, 'fetch', async (_url, options) => {
        assert.equal(options.method, 'POST')
        assert.equal(options.headers.Authorization, 'Bearer test')
        return Response.json({ recommendations: [9, 2, 7, 1].map((id, i) => ({ restaurantId: id, rank: i + 1, restaurantName: String(id), city: null, address: null, category: null, website: null, rating: 4, dishes: [], reason: 'Motivering' })), message: null })
    })
    const response = await getRecommendations({ query: 'pizza', city: 'Stockholm', maxPrice: 200, allergens: [] }, 'http://localhost:8081', 'test', new AbortController().signal)
    assert.deepEqual(response.recommendations.map(r => r.id), [9, 2, 7])
})
test('unexpected AI response is rejected', async t => {
    t.mock.method(globalThis, 'fetch', async () => Response.json({ recommendations: [{}], message: null }))
    await assert.rejects(getRecommendations({ query: 'pizza', city: 'Stockholm', maxPrice: 200, allergens: [] }, '', 'test', new AbortController().signal), /oväntat svar/)
})
