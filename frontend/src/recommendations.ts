import { SearchError, httpSearchError } from './searchSupport.ts'
import type { RestaurantCardData } from './types/restaurant'

export const budgets = [200, 500, 1000, 999999] as const
export type Allergen = 'gluten' | 'laktos' | 'vegetariskt' | 'nötter' | 'skaldjur'
// API tar fria strängar, inte en enum. Nötter begränsas inte till jordnötter.
export type RecommendationRequest = { query: string; city: 'Stockholm' | 'Uppsala'; maxPrice: number; allergens: Allergen[] }
export type Recommendation = RestaurantCardData & { rank: number; reason: string | null; city: string | null; address: string | null; website: string | null }
export async function getRecommendations(body: RecommendationRequest, base: string, token: string, signal: AbortSignal): Promise<{ recommendations: Recommendation[]; message: string | null }> {
    if (!token) throw httpSearchError(401)
    const response = await fetch(base.replace(/\/$/, '') + '/api/recommendations', {
        method: 'POST', signal, headers: { Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' }, body: JSON.stringify(body),
    })
    if (!response.ok) throw httpSearchError(response.status)
    const invalid = () => new SearchError('AI-tjänsten skickade ett oväntat svar. Försök igen.')
    let data
    try { data = await response.json() } catch { throw invalid() }
    const nullableText = (v: unknown) => v === null || typeof v === 'string'
    if (!data || !Array.isArray(data.recommendations) || !nullableText(data.message)) throw invalid()
    const recommendations: Recommendation[] = []
    const seen = new Set<number>()
    for (const r of data.recommendations) {
        if (!r || !Number.isSafeInteger(r.restaurantId) || !Number.isSafeInteger(r.rank) || typeof r.restaurantName !== 'string'
            || !['city', 'address', 'category', 'website', 'reason'].every(k => nullableText(r[k]))
            || !(r.rating === null || (typeof r.rating === 'number' && Number.isFinite(r.rating)))
            || !Array.isArray(r.dishes) || !r.dishes.every((d: { id: number; name: string; description: unknown; price: number }) => d && Number.isSafeInteger(d.id) && typeof d.name === 'string' && nullableText(d.description) && typeof d.price === 'number' && Number.isFinite(d.price) && d.price >= 0)) throw invalid()
        if (seen.has(r.restaurantId)) continue
        seen.add(r.restaurantId)
        recommendations.push({ id: r.restaurantId, name: r.restaurantName, category: r.category, rank: r.rank, rating: r.rating, reason: r.reason, city: r.city, address: r.address, website: r.website, matchedDishes: r.dishes, imageUrl: r.imageUrl })
    }
    return { recommendations: recommendations.slice(0, 3), message: data.message }
}
