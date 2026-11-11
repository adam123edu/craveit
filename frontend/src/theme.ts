export type ThemePreference = 'dark' | 'light' | 'system'

const STORAGE_KEY = 'craveit-theme'
let preference: ThemePreference = 'system'
let mediaQuery: MediaQueryList
let initialized = false
const listeners = new Set<() => void>()

function isThemePreference(value: unknown): value is ThemePreference {
    return value === 'dark' || value === 'light' || value === 'system'
}

function applyTheme() {
    document.documentElement.dataset.theme = preference === 'system'
        ? (mediaQuery.matches ? 'dark' : 'light')
        : preference
}

// Körs innan appen väntar på Keycloak. Blockerad lagring hindrar inte temaväxling.
export function initializeTheme() {
    if (initialized) return
    initialized = true
    mediaQuery = window.matchMedia('(prefers-color-scheme: dark)')
    try {
        const saved = window.localStorage.getItem(STORAGE_KEY)
        if (isThemePreference(saved)) preference = saved
    } catch {
        // System används om webbläsaren inte tillåter localStorage.
    }
    applyTheme()
    mediaQuery.addEventListener('change', () => {
        if (preference === 'system') applyTheme()
    })
    window.addEventListener('storage', event => {
        if (event.key !== STORAGE_KEY && event.key !== null) return
        preference = isThemePreference(event.newValue) ? event.newValue : 'system'
        applyTheme()
        listeners.forEach(listener => listener())
    })
}

export function getThemePreference() {
    return preference
}

export function setThemePreference(value: ThemePreference) {
    preference = value
    applyTheme()
    try {
        window.localStorage.setItem(STORAGE_KEY, value)
    } catch {
        // Valet fungerar fortfarande under den aktuella sessionen.
    }
    listeners.forEach(listener => listener())
}

export function subscribeToTheme(listener: () => void) {
    listeners.add(listener)
    return () => { listeners.delete(listener) }
}
