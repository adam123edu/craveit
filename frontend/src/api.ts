// Mikrotjänsterna som frontenden kollar, adresserna gäller när de körs lokalt
export const SERVICES = [
    { name: 'restaurant-service', url: 'http://localhost:8080' },
    { name: 'ai-recommendation-service', url: 'http://localhost:8081' },
]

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