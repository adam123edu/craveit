// Matchar DishResponse.java. Prisets valuta anges inte i API-kontraktet.
export type DishResponse = {
    id: number
    restaurantId: number
    restaurantName: string
    name: string
    description: string | null
    price: number | null
    imageUrl?: string | null
}
