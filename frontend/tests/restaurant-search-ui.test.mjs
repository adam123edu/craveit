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
for (const name of ['RestaurantSearch', 'SearchField', 'RestaurantCard']) {
    const url = new URL(`../src/components/${name}.tsx`, import.meta.url)
    const { code } = await transformWithOxc(readFileSync(url, 'utf8'), fileURLToPath(url), { jsx: { runtime: 'automatic' } })
    sources.set(url.href, code)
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
const { default: RestaurantSearch } = await import('../src/components/RestaurantSearch.tsx')

function successfulFetch(url) {
    return Promise.resolve(Response.json(url.includes('/dishes/') ? [] : [{
        id: 1, name: 'Pizza Test', category: 'Pizza', city: 'Uppsala', address: null, website: null,
    }]))
}

test('empty results show the no-matches message and allow another search', async t => {
    const fetchMock = t.mock.method(globalThis, 'fetch', async () => Response.json([]))
    const host = await mount(t, RestaurantSearch)
    await submit(host)
    assert.match(host.querySelector('[role="status"]').textContent, /Inga restauranger hittades för ”pizza”/)
    assert.equal(host.querySelector('[role="alert"]'), null)
    fetchMock.mock.mockImplementation(successfulFetch)
    await submit(host, 'Pizza')
    assert.match(host.querySelector('[role="status"]').textContent, /1 restauranger hittades/)
    assert.match(host.querySelector('article').textContent, /Pizza Test/)
})

for (const scenario of [
    { name: 'HTTP 500', fail: async () => new Response(null, { status: 500 }), message: /Sökningen kunde inte hämtas/ },
    { name: 'network failure', fail: async () => { throw new TypeError('Failed to fetch') }, message: /Kunde inte kontakta restaurangtjänsten/ },
]) {
    test(`${scenario.name} displays an alert and the same page can search successfully again`, async t => {
        const fetchMock = t.mock.method(globalThis, 'fetch', scenario.fail)
        const host = await mount(t, RestaurantSearch)
        await submit(host)
        assert.match(host.querySelector('[role="alert"]').textContent, scenario.message)
        assert.equal(host.querySelector('article'), null)
        assert.equal(host.querySelector('button[type="submit"]').disabled, false)
        fetchMock.mock.mockImplementation(successfulFetch)
        await submit(host, 'Pizza')
        assert.equal(host.querySelector('[role="alert"]'), null)
        assert.match(host.querySelector('article').textContent, /Pizza Test/)
    })
}

test('timeout shows a readable alert, clears loading and permits retry', async t => {
    const timeout = new AbortController()
    const timeoutMock = t.mock.method(AbortSignal, 'timeout', milliseconds => {
        assert.equal(milliseconds, 15000)
        return timeout.signal
    })
    const fetchMock = t.mock.method(globalThis, 'fetch', (_url, options) => new Promise((_resolve, reject) => {
        options.signal.addEventListener('abort', () => reject(options.signal.reason), { once: true })
    }))
    const host = await mount(t, RestaurantSearch)
    await submit(host)
    assert.match(host.querySelector('[role="status"]').textContent, /Söker efter/)
    await act(async () => timeout.abort(new DOMException('Timed out', 'TimeoutError')))
    assert.match(host.querySelector('[role="alert"]').textContent, /Sökningen tog för lång tid. Försök igen./)
    assert.doesNotMatch(host.querySelector('[role="status"]').textContent, /Söker efter/)
    timeoutMock.mock.restore()
    fetchMock.mock.mockImplementation(successfulFetch)
    await submit(host, 'Pizza')
    assert.equal(host.querySelector('[role="alert"]'), null)
    assert.match(host.querySelector('article').textContent, /Pizza Test/)
})
