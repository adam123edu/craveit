import { useState } from 'react'
import RestaurantCard from './RestaurantCard'
import type { RestaurantCardData } from '../types/restaurant'

// Endast fiktiva exempel för CRAVE-31. Detta är inte sökresultat.
const DEMO_RESTAURANTS: RestaurantCardData[] = [
    {
        id: -1,
        name: 'Exempelrestaurang – italienskt',
        category: 'Italienskt',
        priceLevel: 'Mellan',
        rating: 4.3,
        reviewCount: 128,
        distanceMeters: 1200,
        imageUrl: '/demo-restaurant.svg',
        imageAlt: 'Illustration av en fiktiv restaurang, endast exempelbild',
    },
    {
        id: -2,
        name: 'Exempelrestaurang – sushi',
        category: 'Sushi',
    },
]

export default function RestaurantCardDemo() {
    const [selected, setSelected] = useState<RestaurantCardData | null>(null)

    return (
        <section className="restaurant-card-demo" aria-labelledby="restaurant-card-demo-title">
            <h2 id="restaurant-card-demo-title">Resultatkort – demonstration</h2>
            <p className="restaurant-card-demo-intro">
                Fiktiva exempel för att visa kortens utseende. Alla uppgifter är testdata,
                inte riktiga restauranger eller sökresultat.
            </p>
            <div className="restaurant-card-demo-grid">
                {DEMO_RESTAURANTS.map(restaurant => (
                    <RestaurantCard key={restaurant.id} restaurant={restaurant} onShowDetails={setSelected} />
                ))}
            </div>
            <p className="restaurant-card-demo-status" role="status">
                {selected
                    ? `Du valde ”${selected.name}”. Detaljvyn är inte implementerad i denna demonstration.`
                    : 'Prova Visa mer för att välja ett exempelkort.'}
            </p>
        </section>
    )
}
