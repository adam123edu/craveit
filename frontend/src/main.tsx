import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './index.css'
import App from './App.tsx'
import { keycloak } from './auth'
import { initializeTheme } from './theme'

initializeTheme()

// Ritar upp appen
function render() {
    createRoot(document.getElementById('root')!).render(
        <StrictMode>
            <App />
        </StrictMode>,
    )
}

// Keycloak startar först och kollar om användaren redan är inloggad, sedan ritas appen upp
keycloak
    .init({ onLoad: 'check-sso', pkceMethod: 'S256', checkLoginIframe: false })
    .then(render)
