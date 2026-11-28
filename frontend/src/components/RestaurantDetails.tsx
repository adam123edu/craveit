import { useEffect, useState } from 'react'
import { RESTAURANT_API_URL } from '../api'
import { restaurantDetails } from '../restaurantViews'
import { executeSearch } from '../searchSupport'
import type { Recommendation } from '../recommendations'
import type { DishResponse } from '../types/dish'
import './RestaurantDetails.css'
export default function RestaurantDetails({ restaurant, onBack }: { restaurant: Recommendation; onBack: () => void }) {
    const [data, setData] = useState<{ restaurant: Recommendation; dishes: DishResponse[] } | null>(null)
    const [error, setError] = useState('')
    useEffect(() => {
        const controller = new AbortController()
        void executeSearch(restaurant.id, async (id, signal) => [await restaurantDetails(id, RESTAURANT_API_URL, signal)], { signal: controller.signal }).then(outcome => {
            if (controller.signal.aborted) return
            if (outcome.status === 'success') setData(outcome.results[0])
            if (outcome.status === 'error') setError(outcome.message)
        })
        return () => controller.abort()
    }, [restaurant.id])
    const r = data?.restaurant
    const recommended = data?.dishes.filter(d => restaurant.matchedDishes?.some(m => m.id === d.id)) ?? []
    const menu = (dishes: DishResponse[]) => (
        <ul className="detail-menu-list">
            {dishes.map(d => (
                <li key={d.id} className="detail-menu-item">
                    <div className="detail-dish-heading">
                        <h4>{d.name}</h4>
                        <span className="detail-dish-price">{d.price?.toLocaleString('sv-SE')} kr</span>
                    </div>
                    {d.description && <p>{d.description}</p>}
                </li>
            ))}
        </ul>
    )
    return (
        <section className="restaurant-detail" aria-labelledby="detail-title">
            <button type="button" className="detail-back" onClick={onBack}>← Tillbaka till resultaten</button>
            <div className="detail-panel">
            <header className="detail-intro">
                {r?.imageUrl && (
                    <img
                        src={r.imageUrl}
                        alt="Illustrationsbild av restaurangmiljö"
                        className="detail-restaurant-image"
                        loading="lazy"
                    />
                )}
                {r?.category && <p className="detail-category">{r.category}</p>}
                <h2 id="detail-title">{r?.name ?? restaurant.name}</h2>
                {r && <>
                    <p className="detail-address">{[r.address, r.city].filter(Boolean).join(', ')}</p>
                    <p className="detail-rating">{r.rating == null ? 'Betyg saknas' : `${r.rating.toLocaleString('sv-SE')} av 5`}</p>
                </>}
                {error && <p role="alert">{error}</p>}
                {!data && !error && <p role="status">Hämtar restaurang…</p>}
            </header>
            {r && <>
                {restaurant.reason && recommended.length > 0 && (
                    <section className="detail-menu-section" aria-labelledby="detail-recommended">
                        <h3 id="detail-recommended">Rekommenderat för dig</h3>
                        {menu(recommended)}
                    </section>
                )}
                <section className="detail-menu-section" aria-labelledby="detail-menu-title">
                    <h3 id="detail-menu-title">Meny</h3>
                    {data!.dishes.length ? menu(data!.dishes) : <p>Meny saknas.</p>}
                </section>
            </>}
            </div>
        </section>
    )
}
