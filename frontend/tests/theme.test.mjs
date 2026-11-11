import assert from 'node:assert/strict'
import { test } from 'node:test'

let moduleId = 0

async function setup(t, { saved = null, dark = false, blocked = false } = {}) {
    const previousWindow = globalThis.window
    const previousDocument = globalThis.document
    const mediaListeners = new Set()
    const windowListeners = new Map()
    const dataset = {}
    let stored = saved
    const media = {
        matches: dark,
        addEventListener: (_, listener) => mediaListeners.add(listener),
    }
    globalThis.document = { documentElement: { dataset } }
    globalThis.window = {
        matchMedia: query => {
            assert.equal(query, '(prefers-color-scheme: dark)')
            return media
        },
        localStorage: {
            getItem: key => {
                assert.equal(key, 'craveit-theme')
                if (blocked) throw new Error('Storage blocked')
                return stored
            },
            setItem: (key, value) => {
                assert.equal(key, 'craveit-theme')
                if (blocked) throw new Error('Storage blocked')
                stored = value
            },
        },
        addEventListener: (event, listener) => windowListeners.set(event, listener),
    }
    t.after(() => {
        globalThis.window = previousWindow
        globalThis.document = previousDocument
    })
    const theme = await import(`../src/theme.ts?test=${moduleId++}`)
    theme.initializeTheme()
    return {
        theme, dataset,
        saved: () => stored,
        mediaListeners,
        changeSystem: dark => {
            media.matches = dark
            mediaListeners.forEach(listener => listener())
        },
        storage: event => windowListeners.get('storage')(event),
    }
}

test('first visit follows system, including live OS changes', async t => {
    const { theme, dataset, changeSystem } = await setup(t, { dark: true })
    assert.equal(theme.getThemePreference(), 'system')
    assert.equal(dataset.theme, 'dark')
    changeSystem(false)
    assert.equal(dataset.theme, 'light')
})

test('saved explicit choice wins over system on startup', async t => {
    const { theme, dataset, changeSystem } = await setup(t, { saved: 'light', dark: true })
    assert.equal(theme.getThemePreference(), 'light')
    assert.equal(dataset.theme, 'light')
    changeSystem(true)
    assert.equal(dataset.theme, 'light')
})

test('switching all choices applies immediately, saves and notifies React', async t => {
    const { theme, dataset, saved, changeSystem } = await setup(t)
    let notifications = 0
    const unsubscribe = theme.subscribeToTheme(() => notifications++)
    theme.setThemePreference('dark')
    assert.equal(dataset.theme, 'dark')
    assert.equal(saved(), 'dark')
    theme.setThemePreference('light')
    assert.equal(dataset.theme, 'light')
    assert.equal(saved(), 'light')
    theme.setThemePreference('system')
    assert.equal(saved(), 'system')
    changeSystem(true)
    assert.equal(dataset.theme, 'dark')
    assert.equal(theme.getThemePreference(), 'system')
    assert.equal(notifications, 3)
    unsubscribe()
    theme.setThemePreference('light')
    assert.equal(notifications, 3)
})

for (const saved of ['dark', 'light', 'system']) {
    test(`saved ${saved} survives a fresh initialization`, async t => {
        const { theme, dataset } = await setup(t, { saved, dark: true })
        assert.equal(theme.getThemePreference(), saved)
        assert.equal(dataset.theme, saved === 'system' ? 'dark' : saved)
    })
}

test('invalid saved values fall back to system', async t => {
    const { theme, dataset } = await setup(t, { saved: 'invalid' })
    assert.equal(theme.getThemePreference(), 'system')
    assert.equal(dataset.theme, 'light')
})

test('blocked localStorage does not break theme selection', async t => {
    const { theme, dataset } = await setup(t, { blocked: true })
    theme.setThemePreference('dark')
    assert.equal(dataset.theme, 'dark')
    assert.equal(theme.getThemePreference(), 'dark')
})

test('other tabs synchronize choice and removing it restores system', async t => {
    const { theme, dataset, storage } = await setup(t)
    storage({ key: 'unrelated', newValue: 'dark' })
    assert.equal(dataset.theme, 'light')
    storage({ key: 'craveit-theme', newValue: 'dark' })
    assert.equal(dataset.theme, 'dark')
    assert.equal(theme.getThemePreference(), 'dark')
    storage({ key: 'craveit-theme', newValue: null })
    assert.equal(dataset.theme, 'light')
    assert.equal(theme.getThemePreference(), 'system')
})

test('initialization does not register duplicate system listeners', async t => {
    const { theme, mediaListeners } = await setup(t)
    theme.initializeTheme()
    assert.equal(mediaListeners.size, 1)
})
