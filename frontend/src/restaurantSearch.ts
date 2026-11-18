import type { RestaurantResponse } from './types/restaurant'
import type { DishResponse } from './types/dish'

export type RestaurantSearchResult = RestaurantResponse & { matchedDishes: DishResponse[] }

import { httpSearchError, readApiList } from './searchSupport.ts'

// Beh?ll exportnamnet f?r befintliga konsumenter och tester.
export { SearchError as RestaurantSearchError } from './searchSupport.ts'

const normalize = (value: string) => value.normalize('NFC').toLocaleLowerCase('sv-SE')

// Sökresultat dedupliceras med restaurang-id, aldrig med restaurangnamnet.
export function combineSearchResults(restaurants: RestaurantResponse[], dishes: DishResponse[], query: string): RestaurantSearchResult[] {
    const term = normalize(query.trim())
    if (!term) return []
    const dishesByRestaurant = new Map<number, DishResponse[]>()
    for (const dish of dishes) {
        const group = dishesByRestaurant.get(dish.restaurantId) ?? []
        if (!group.some(previous => previous.id === dish.id)) group.push(dish)
        dishesByRestaurant.set(dish.restaurantId, group)
    }
    const results = new Map<number, RestaurantSearchResult>()
    for (const restaurant of restaurants) {
        const matchedDishes = dishesByRestaurant.get(restaurant.id) ?? []
        if (normalize(restaurant.name).includes(term)
            || normalize(restaurant.category ?? '').includes(term)
            || matchedDishes.length > 0) {
            results.set(restaurant.id, { ...restaurant, matchedDishes })
        }
    }
    return [...results.values()].sort((a, b) => a.name.localeCompare(b.name, 'sv-SE'))
}

function isObject(item: unknown): item is Record<string, unknown> {
    return typeof item === 'object' && item !== null
}

function isRestaurant(item: unknown) {
    return isObject(item) && Number.isSafeInteger(item.id) && typeof item.name === 'string'
        && ['category', 'city', 'address', 'website'].every(key => item[key] === null || typeof item[key] === 'string')
}

function isDish(item: unknown) {
    return isObject(item) && Number.isSafeInteger(item.id) && Number.isSafeInteger(item.restaurantId)
        && typeof item.name === 'string' && typeof item.restaurantName === 'string'
        && (item.description === null || typeof item.description === 'string')
        && (item.price === null || (typeof item.price === 'number' && Number.isFinite(item.price) && item.price >= 0))
}

export async function searchRestaurants(query: string, options: {
    baseUrl: string
    accessToken: string
    signal?: AbortSignal
}): Promise<RestaurantSearchResult[]> {
    const term = query.trim()
    if (!term) return []
    if (!options.accessToken) throw httpSearchError(401)
    const base = options.baseUrl.replace(/\/+$/, '')
    const request = { signal: options.signal, headers: { Authorization: `Bearer ${options.accessToken}` } }
    const [restaurants, dishes] = await Promise.all([
        fetch(`${base}/api/restaurants`, request).then(response => readApiList<RestaurantResponse>(response, isRestaurant)),
        fetch(`${base}/api/dishes/search?${new URLSearchParams({ dishName: term })}`, request)
            .then(response => readApiList<DishResponse>(response, isDish)),
    ])
    return combineSearchResults(restaurants, dishes, term)
}
