import assert from 'node:assert/strict'
import { test } from 'node:test'
import { executeSearch, readApiList, emptySearchMessage, searchErrorMessage } from '../src/searchSupport.ts'

test('future criteria objects pass through unchanged and empty lists stay successful', async () => {
    const criteria = { city: 'Uppsala', text: '', maxPrice: 200, allergies: ['nötter'], preferences: ['vegetariskt'] }
    const result = await executeSearch(criteria, async (received, signal) => {
        assert.equal(received, criteria)
        assert.ok(signal instanceof AbortSignal)
        return []
    }, { signal: new AbortController().signal })
    assert.deepEqual(result, { status: 'success', results: [] })
    assert.match(emptySearchMessage(), /Inga resultat hittades/)
    assert.match(emptySearchMessage('pizza'), /Inga restauranger hittades för ”pizza”/)
})

test('unavailable service has a technical message and a new operation succeeds', async () => {
    const options = { signal: new AbortController().signal, service: 'AI-tjänsten' }
    const result = await executeSearch({}, async () => { throw new TypeError('fetch failed') }, options)
    assert.equal(result.status, 'error')
    assert.match(result.message, /Kunde inte kontakta AI-tjänsten/)
    assert.deepEqual(await executeSearch({}, async () => [1], options), { status: 'success', results: [1] })
})

test('timeout finishes even when an adapter ignores cancellation', async t => {
    const timeout = new AbortController()
    t.mock.method(AbortSignal, 'timeout', () => timeout.signal)
    const operation = executeSearch({}, () => new Promise(() => {}), { signal: new AbortController().signal })
    timeout.abort(new DOMException('timeout', 'TimeoutError'))
    assert.deepEqual(await operation, { status: 'error', message: 'Sökningen tog för lång tid. Försök igen.' })
})

test('user cancellation is distinct from service failure', async () => {
    const controller = new AbortController()
    const operation = executeSearch('', () => new Promise(() => {}), { signal: controller.signal })
    controller.abort()
    assert.deepEqual(await operation, { status: 'cancelled' })
})

test('shared API reader validates lists, HTTP failures, JSON and response shape', async () => {
    const valid = item => typeof item === 'number'
    assert.deepEqual(await readApiList(Response.json([]), valid), [])
    assert.deepEqual(await readApiList(Response.json([1]), valid), [1])
    for (const response of [Response.json({}), Response.json(['wrong']), new Response('broken')]) {
        await assert.rejects(readApiList(response, valid), /oväntat svar/)
    }
    await assert.rejects(readApiList(new Response(null, { status: 503 }), valid), /Sökningen kunde inte hämtas/)
    assert.equal(searchErrorMessage(new Error('internal secret')), 'Sökningen misslyckades. Försök igen.')
})
