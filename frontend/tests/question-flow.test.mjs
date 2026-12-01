import assert from 'node:assert/strict'
import { test } from 'node:test'
import { readFileSync, existsSync } from 'node:fs'
import { registerHooks } from 'node:module'
import { fileURLToPath } from 'node:url'
import { transformWithOxc } from 'vite'
import { JSDOM } from 'jsdom'
import { act } from 'react'
import { mount, submit } from './helpers/reactSearch.mjs'

const dom = new JSDOM('<!doctype html><html><body></body></html>', { url: 'http://localhost:5173' })
globalThis.window = dom.window
globalThis.document = dom.window.document
globalThis.HTMLElement = dom.window.HTMLElement
globalThis.IS_REACT_ACT_ENVIRONMENT = true
await import('react-dom/client')

const sources = new Map()
for (const name of ['QuestionFlow', 'RestaurantCard', 'RestaurantDetails']) {
    const url = new URL(`../src/components/${name}.tsx`, import.meta.url)
    const { code } = await transformWithOxc(readFileSync(url, 'utf8'), fileURLToPath(url), { jsx: { runtime: 'automatic' } })
    sources.set(url.href, code.replace("import.meta.env.VITE_AI_API_URL", "'http://localhost:8081'"))
}
registerHooks({
    resolve(specifier, context, nextResolve) {
        if (context.parentURL?.includes('/src/') && specifier.startsWith('.')) {
            for (const extension of ['', '.tsx', '.ts']) {
                const url = new URL(specifier + extension, context.parentURL)
                if (existsSync(url)) return { url: url.href, shortCircuit: true }
            }
        }
        return nextResolve(specifier, context)
    },
    load(url, context, nextLoad) {
        let source = sources.get(url)
        if (url.endsWith('/src/auth.ts')) source = `export const isLoggedIn = () => true; export const login = () => {}; export const keycloak = { token: 'test-token', updateToken: async () => {} };`
        if (url.endsWith('/src/api.ts')) source = `export const RESTAURANT_API_URL = 'http://localhost:8080';`
        if (url.endsWith('.css')) source = 'export {}'
        return source === undefined ? nextLoad(url, context) : { source, format: 'module', shortCircuit: true }
    },
})

const { default: QuestionFlow } = await import('../src/components/QuestionFlow.tsx')
async function click(host, text) {
    const button = [...host.querySelectorAll('button')].find(b => b.textContent === text)
    assert.ok(button, text)
    await act(async () => button.click())
}

for (const message of [null, 'AI-urvalet är inte tillgängligt just nu. Här är restaurangerna sorterade på betyg.']) {
    test(`result view shows only the server fallback message: ${message !== null}`, async t => {
        t.mock.method(globalThis, 'fetch', async () => Response.json({ recommendations: [], message }))
        const host = await mount(t, QuestionFlow)
        await submit(host, 'pizza'); await click(host, 'Stockholm'); await click(host, 'Nästa')
        await click(host, '200 kr'); await click(host, 'Nästa')
        assert.equal(host.querySelector('.flow-warning'), null)
        assert.equal(host.querySelector('.flow-progress').textContent, 'Steg 4 av 4')
        await click(host, 'Nej'); await click(host, 'Visa resultat')
        assert.equal(host.querySelector('.flow-progress'), null)
        assert.equal(host.querySelector('h2').textContent, 'Dina rekommendationer')
        assert.equal(host.textContent.includes('AI-urvalet är inte tillgängligt'), message !== null)
        assert.equal(host.querySelector('.flow-warning'), null)
    })
}
test('answers survive navigation, choices are exclusive, and only the final step calls AI', async t => {
    const calls = []
    t.mock.method(globalThis, 'fetch', async (_url, options) => { calls.push(options); return Response.json({ recommendations: [], message: null }) })
    const host = await mount(t, QuestionFlow)
    assert.equal(host.querySelector('.flow-progress').textContent, 'Steg 1 av 4')
    await submit(host, 'pizza')
    assert.equal(host.querySelector('.flow-progress').textContent, 'Steg 2 av 4')
    await click(host, 'Stockholm'); await click(host, 'Uppsala')
    assert.equal(host.querySelectorAll('[aria-pressed="true"]').length, 1)
    await click(host, 'Nästa')
    assert.equal(host.querySelector('.flow-progress').textContent, 'Steg 3 av 4')
    await click(host, '200 kr'); await click(host, 'Över 1000 kr')
    assert.equal(host.querySelectorAll('[aria-pressed="true"]').length, 1)
    await click(host, 'Tillbaka')
    assert.equal(host.querySelector('[aria-pressed="true"]').textContent, 'Uppsala')
    await click(host, 'Nästa'); await click(host, 'Nästa'); await click(host, 'Ja'); assert.equal(host.querySelector('.flow-warning'), null); await click(host, 'Nästa')
    await click(host, 'Gluten'); await click(host, 'Vegetariskt')
    assert.equal(host.querySelector('.flow-progress').textContent, 'Steg 4 av 4')
    assert.equal(host.querySelectorAll('[aria-pressed="true"]').length, 2)
    assert.equal(calls.length, 0)
    await click(host, 'Visa resultat')
    assert.deepEqual(JSON.parse(calls[0].body), { query: 'pizza', city: 'Uppsala', maxPrice: 999999, allergens: ['gluten', 'vegetariskt'] })
    assert.match(host.textContent, /Inga restauranger hittades/)
    assert.equal(host.querySelector('.flow-progress'), null)
    await click(host, 'Tillbaka')
    assert.equal(host.querySelector('input').value, '')
    assert.equal(host.querySelector('.flow-progress').textContent, 'Steg 1 av 4')

})

for (const [label, maxPrice] of [['200 kr', 200], ['500 kr', 500], ['1000 kr', 1000], ['Över 1000 kr', 999999]]) {
    test(`budget choice "${label}" sends maxPrice ${maxPrice}`, async t => {
        const fetchMock = t.mock.method(globalThis, 'fetch', async () => Response.json({ recommendations: [], message: null }))
        const host = await mount(t, QuestionFlow)
        await submit(host, 'pizza'); await click(host, 'Stockholm'); await click(host, 'Nästa')
        assert.equal(host.querySelector('h2').textContent, 'Vad är din maxbudget?')
        await click(host, label)
        assert.equal(host.querySelector('[aria-pressed="true"]').textContent, label)
        await click(host, 'Nästa'); await click(host, 'Nej'); await click(host, 'Visa resultat')
        assert.equal(fetchMock.mock.callCount(), 1)
        assert.equal(JSON.parse(fetchMock.mock.calls[0].arguments[1].body).maxPrice, maxPrice)
    })
}

test('API failure permits going back and retrying without losing answers', async t => {
    const fetchMock = t.mock.method(globalThis, 'fetch', async () => new Response(null, { status: 500 }))
    const host = await mount(t, QuestionFlow)
    await submit(host, 'sushi'); await click(host, 'Stockholm'); await click(host, 'Nästa')
    await click(host, '500 kr'); await click(host, 'Nästa'); await click(host, 'Nej'); await click(host, 'Visa resultat')
    assert.match(host.querySelector('[role="alert"]').textContent, /kunde inte hämtas/)
    fetchMock.mock.mockImplementation(async () => Response.json({ recommendations: [], message: null }))
    await click(host, 'Tillbaka'); await submit(host, 'pizza'); await click(host, 'Stockholm'); await click(host, 'Nästa'); await click(host, '200 kr'); await click(host, 'Nästa'); await click(host, 'Nej'); await click(host, 'Visa resultat')
    assert.equal(host.querySelector('[role="alert"]'), null)
    assert.match(host.textContent, /Inga restauranger hittades/)
})
