import assert from 'node:assert/strict'
import { test } from 'node:test'
import { combineSearchResults, searchRestaurants, RestaurantSearchError } from '../src/restaurantSearch.ts'

const restaurant = (id, name, category = null) => ({ id, name, category, city: 'Uppsala', address: null, website: null })
const dish = (id, restaurantId, name, price = 125) => ({ id, restaurantId, restaurantName: 'Restaurang', name, description: null, price })
const restaurants = [restaurant(1, 'Alfa', 'Italienskt'), restaurant(2, 'Sushihuset', 'Japanskt'), restaurant(3, 'Alfa', null)]

test('restaurant names and categories match regardless of case', () => {
    assert.deepEqual(combineSearchResults(restaurants, [], ' ALFA ').map(item => item.id), [1, 3])
    assert.deepEqual(combineSearchResults(restaurants, [], 'ITALIENSKT').map(item => item.id), [1])
    assert.deepEqual(combineSearchResults(restaurants, [], 'sushi').map(item => item.id), [2])
})

test('dish matches are joined by restaurant ID, with one card per restaurant', () => {
    const dishes = [dish(10, 2, 'Pizza'), dish(11, 2, 'Pizza special', 0), dish(10, 2, 'Pizza'), dish(12, 999, 'Pizza')]
    const result = combineSearchResults(restaurants, dishes, 'pizza')
    assert.equal(result.length, 1)
    assert.equal(result[0].id, 2)
    assert.deepEqual(result[0].matchedDishes.map(item => item.id), [10, 11])
    assert.equal(result[0].matchedDishes[1].price, 0)
})

test('restaurant and dish matches form a union without adding guessed data', () => {
    const result = combineSearchResults(restaurants, [dish(10, 2, 'Alfa special')], 'alfa')
    assert.deepEqual(result.map(item => item.id), [1, 3, 2])
    for (const item of result) {
        assert.equal(item.imageUrl, undefined)
        assert.equal(item.rating, undefined)
        assert.equal(item.distanceMeters, undefined)
        assert.equal(item.priceLevel, undefined)
    }
})

test('empty input and no matches produce no cards', () => {
    assert.deepEqual(combineSearchResults(restaurants, [dish(10, 2, 'Pizza')], '  '), [])
    assert.deepEqual(combineSearchResults(restaurants, [], 'xyz123'), [])
})

test('uses existing endpoints, encoded dishName, bearer token and abort signal', async t => {
    const requests = []
    const signal = new AbortController().signal
    t.mock.method(globalThis, 'fetch', async (url, options) => {
        requests.push({ url, options })
        return Response.json(url.includes('/dishes/') ? [dish(10, 2, 'Pizza & ost')] : restaurants)
    })
    const result = await searchRestaurants(' Pizza & ost ', { baseUrl: 'http://localhost:8080/', accessToken: 'test-token', signal })
    assert.equal(result[0].id, 2)
    assert.deepEqual(requests.map(item => item.url), [
        'http://localhost:8080/api/restaurants',
        'http://localhost:8080/api/dishes/search?dishName=Pizza+%26+ost',
    ])
    for (const request of requests) {
        assert.equal(request.options.headers.Authorization, 'Bearer test-token')
        assert.equal(request.options.signal, signal)
    }
})

test('empty query makes no network requests', async t => {
    const mock = t.mock.method(globalThis, 'fetch', () => { throw new Error('Unexpected fetch') })
    assert.deepEqual(await searchRestaurants('  ', { baseUrl: '', accessToken: '' }), [])
    assert.equal(mock.mock.callCount(), 0)
})

test('guests search without sending an Authorization header', async t => {
    const mock = t.mock.method(globalThis, 'fetch', async (_url, options) => {
        assert.equal(options.headers.Authorization, undefined)
        return Response.json([])
    })
    assert.deepEqual(await searchRestaurants('pizza', { baseUrl: '' }), [])
    assert.equal(mock.mock.callCount(), 2)
})

for (const status of [401, 403, 500]) {
    test(`HTTP ${status} is reported instead of displaying partial or fake results`, async t => {
        t.mock.method(globalThis, 'fetch', async url => url.includes('/dishes/')
            ? new Response(null, { status }) : Response.json(restaurants))
        await assert.rejects(searchRestaurants('alfa', { baseUrl: '', accessToken: 'test' }), error =>
            error instanceof RestaurantSearchError && error.status === status)
    })
}

test('malformed responses are rejected safely', async t => {
    for (const response of [{ error: 'not a list' }, [{ name: 'No ID' }]]) {
        const mock = t.mock.method(globalThis, 'fetch', async () => Response.json(response))
        await assert.rejects(searchRestaurants('pizza', { baseUrl: '', accessToken: 'test' }), /oväntat svar/)
        mock.mock.restore()
    }
})

test('network failures and cancellation are propagated for the UI to handle', async t => {
    t.mock.method(globalThis, 'fetch', async () => { throw new TypeError('Network unavailable') })
    await assert.rejects(searchRestaurants('pizza', { baseUrl: '', accessToken: 'test' }), TypeError)
    t.mock.restoreAll()
    const controller = new AbortController()
    controller.abort()
    t.mock.method(globalThis, 'fetch', async (_url, options) => {
        options.signal.throwIfAborted()
    })
    await assert.rejects(searchRestaurants('pizza', { baseUrl: '', accessToken: 'test', signal: controller.signal }), { name: 'AbortError' })
})

test('invalid JSON produces a readable error instead of a parser exception', async t => {
    t.mock.method(globalThis, 'fetch', async () => new Response('<html>Error</html>'))
    await assert.rejects(searchRestaurants('pizza', { baseUrl: '', accessToken: 'test' }), /oväntat svar/)
})
