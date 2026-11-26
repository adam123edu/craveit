import { useId, useState } from 'react'
import type { RestaurantCardData } from '../types/restaurant'
import './RestaurantCard.css'

export type RestaurantCardProps = {
    restaurant: RestaurantCardData
    resultImageUrl?: string
    onShowDetails?: (restaurant: RestaurantCardData) => void
}

const decimal = new Intl.NumberFormat('sv-SE', { maximumFractionDigits: 1 })
const integer = new Intl.NumberFormat('sv-SE', { maximumFractionDigits: 0 })
const price = new Intl.NumberFormat('sv-SE', { maximumFractionDigits: 2 })

export default function RestaurantCard({ restaurant, resultImageUrl, onShowDetails }: RestaurantCardProps) {
    const titleId = useId()
    const [failedImage, setFailedImage] = useState<string | null>(null)
    const { name, category, priceLevel, rating, reviewCount, distanceMeters } = restaurant
    const matchedDish = restaurant.matchedDishes
        ?.find(dish => dish.imageUrl?.trim())
    const imageUrl = resultImageUrl?.trim()
        || matchedDish?.imageUrl?.trim()
        || restaurant.imageUrl?.trim()
    const hasRating = typeof rating === 'number' && Number.isFinite(rating) && rating >= 0 && rating <= 5
    const hasReviews = typeof reviewCount === 'number' && Number.isSafeInteger(reviewCount) && reviewCount >= 0
    const hasDistance = typeof distanceMeters === 'number' && Number.isFinite(distanceMeters) && distanceMeters >= 0

    return (
        <article className="restaurant-card" aria-labelledby={titleId}>
            <div className="restaurant-card-media">
                {imageUrl && failedImage !== imageUrl ? (
                    <img
                        src={imageUrl}
                        alt={resultImageUrl
                            ? 'Illustrationsbild'
                            : matchedDish
                                ? `Illustrationsbild av ${matchedDish.name}`
                                : restaurant.imageAlt?.trim() || `Bild av ${name}`}
                        loading="lazy"
                        decoding="async"
                        onError={() => setFailedImage(imageUrl)}
                    />
                ) : (
                    <span className="restaurant-card-placeholder">Bild saknas</span>
                )}
            </div>
            <div className="restaurant-card-body">
                <h3 id={titleId}>{name}</h3>
                <dl className="restaurant-card-facts">
                    <div><dt>Mat</dt><dd>{category?.trim() || 'Mattyp saknas'}</dd></div>
                    {priceLevel?.trim() && <div><dt>Prisnivå</dt><dd>{priceLevel}</dd></div>}
                    <div>
                        <dt>Betyg</dt>
                        <dd>{hasRating ? `${decimal.format(rating)} av 5` : 'Betyg saknas'}</dd>
                    </div>
                    {hasReviews && (
                        <div><dt>Recensioner</dt><dd>{integer.format(reviewCount)}</dd></div>
                    )}
                    {hasDistance && (
                        <div>
                            <dt>Avstånd</dt>
                            <dd>{distanceMeters < 1000
                                ? `${integer.format(distanceMeters)} m`
                                : `${decimal.format(distanceMeters / 1000)} km`}</dd>
                        </div>
                    )}
                </dl>
                {restaurant.matchedDishes && restaurant.matchedDishes.length > 0 && (
                    <div className="restaurant-card-dishes">
                        <h4>Maträtter</h4>
                        <ul>
                            {restaurant.matchedDishes.slice(0, 3).map(dish => (
                                <li key={dish.id}>
                                    <span>{dish.name}</span>
                                    {typeof dish.price === 'number' && Number.isFinite(dish.price) && dish.price >= 0 && (
                                        <span>Pris: {price.format(dish.price)}</span>
                                    )}
                                </li>
                            ))}
                        </ul>
                    </div>
                )}
                {onShowDetails && <button type="button" className="primary restaurant-card-details" onClick={() => onShowDetails(restaurant)}>
                    Visa mer <span className="restaurant-card-sr-only">om {name}</span>
                </button>}
            </div>
        </article>
    )
}
