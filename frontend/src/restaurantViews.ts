import { readApiList, httpSearchError, SearchError } from './searchSupport.ts'
import type { RecommendationRequest, Recommendation } from './recommendations'
import type { DishResponse } from './types/dish'

const object = (v: unknown): v is Record<string, unknown> => !!v && typeof v === 'object'
export async function guestResults(body: RecommendationRequest, base: string, signal: AbortSignal): Promise<Recommendation[]> {
    const params = new URLSearchParams({ city: body.city, maxPrice: String(body.maxPrice) })
    const dishes = new URLSearchParams({ dishName: body.query, maxPrice: String(body.maxPrice) })
    const [restaurants, matches] = await Promise.all([
        fetch(`${base}/api/restaurants/search?${params}`, { signal }).then(r => readApiList<Recommendation & { id: number; name: string }>(r, v => object(v) && Number.isSafeInteger(v.id) && typeof v.name === 'string' && (v.rating === null || typeof v.rating === 'number'))),
        fetch(`${base}/api/dishes/search?${dishes}`, { signal }).then(r => readApiList<DishResponse>(r, v => object(v) && Number.isSafeInteger(v.restaurantId) && Number.isSafeInteger(v.id) && typeof v.name === 'string' && typeof v.price === 'number')),
    ])
    // Koppla redan backendfiltrerade maträtter till redan backendfiltrerade restauranger.
    return restaurants.map(r => ({ ...r, rank: 0, reason: null, matchedDishes: matches.filter(d => d.restaurantId === r.id) }))
        .filter(r => r.matchedDishes.length > 0)
        .sort((a, b) => (b.rating ?? -1) - (a.rating ?? -1)).slice(0, 3)
}

export async function restaurantDetails(id: number, base: string, signal: AbortSignal) {
    if (!Number.isSafeInteger(id) || id <= 0) throw new SearchError('Ogiltigt restaurang-ID.')
    const response = await fetch(`${base}/api/restaurants/${id}`, { signal })
    if (response.status === 404) throw new SearchError('Restaurangen finns inte.')
    if (!response.ok) throw httpSearchError(response.status)
    const restaurant = await response.json()
    if (!object(restaurant) || restaurant.id !== id || typeof restaurant.name !== 'string') throw new SearchError('Ogiltigt restaurangsvar.')
    const dishes = await fetch(`${base}/api/dishes`, { signal }).then(r => readApiList<DishResponse>(r, v => object(v) && Number.isSafeInteger(v.restaurantId) && typeof v.name === 'string' && typeof v.price === 'number'))
    return { restaurant: restaurant as unknown as Recommendation, dishes: dishes.filter(d => d.restaurantId === id) }
}
