// Mikrotjänsterna som frontenden kollar, adresserna gäller när de körs lokalt
export const RESTAURANT_API_URL = import.meta.env.VITE_RESTAURANT_API_URL || 'http://localhost:8080'

export const SERVICES = [
    {
        name: 'restaurant-service',
        url: RESTAURANT_API_URL,
    },
    {
        name: 'ai-recommendation-service',
        url: import.meta.env.VITE_AI_API_URL
            || (import.meta.env.DEV ? 'http://localhost:8081' : ''),
    },
].filter(service => service.url)

// Svaret från /health, samma fält som Health-recorden i HealthController
export type Health = { name: string; status: string; code: number }

// Hämtar /health från en mikrotjänst, kastar fel om svaret inte är 200 (OK)
export async function fetchHealth(url: string): Promise<Health> {
    const response = await fetch(url + '/health')
    if (!response.ok) {
        throw new Error('Status ' + response.status)
    }
    return response.json()
}
