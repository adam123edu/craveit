// Matchar restaurant-service/dto/RestaurantResponse.java. Ingen API-koppling här.
export type RestaurantResponse = {
    id: number
    name: string
    city: string | null
    address: string | null
    category: string | null
    website: string | null
}

// Valfria visningsfält är inte en del av backendens nuvarande kontrakt.
// Ett RestaurantResponse-objekt kan skickas direkt till RestaurantCard.
export type RestaurantCardData = Pick<RestaurantResponse, 'id' | 'name'>
    & Partial<Pick<RestaurantResponse, 'category'>> & {
        priceLevel?: string | null
        /** Betyg på skalan 0–5. */
        rating?: number | null
        reviewCount?: number | null
        /** Avstånd i meter, beräknat utanför kortet. */
        distanceMeters?: number | null
        imageUrl?: string | null
        imageAlt?: string | null
    }
