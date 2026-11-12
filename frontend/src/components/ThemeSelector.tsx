import { useId, useSyncExternalStore } from 'react'
import { getThemePreference, setThemePreference, subscribeToTheme } from '../theme'

export default function ThemeSelector() {
    const id = useId()
    const preference = useSyncExternalStore(subscribeToTheme, getThemePreference)

    return (
        <div className="theme-selector">
            <label htmlFor={id}>Tema</label>
            <select id={id} value={preference} onChange={event => {
                const value = event.target.value
                if (value === 'dark' || value === 'light' || value === 'system') {
                    setThemePreference(value)
                }
            }}>
                <option value="dark">Dark</option>
                <option value="light">Light</option>
                <option value="system">System</option>
            </select>
        </div>
    )
}
