// Allt som appen vet om inloggning går genom den här filen

import Keycloak from 'keycloak-js'

// Keycloak-objektet för realmen craveit, samma klient som i keycloak/craveit-realm.json
export const keycloak = new Keycloak({
    url: import.meta.env.VITE_KEYCLOAK_URL
        || 'http://localhost:8180',
    realm: 'craveit',
    clientId: 'craveit-frontend',
})

export function isLoggedIn(): boolean { return keycloak.authenticated === true }
export function username(): string { return keycloak.tokenParsed?.preferred_username ?? '' }

// Skickar användaren till Keycloaks inloggningssida, och tillbaka till startsidan efteråt
export function login(): void { keycloak.login({ redirectUri: window.location.origin }) }
export function logout(): void { keycloak.logout({ redirectUri: window.location.origin }) }