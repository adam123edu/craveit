import { useEffect, useRef, useState } from 'react'
import SearchField from './SearchField'
import RestaurantCard from './RestaurantCard'
import { isLoggedIn, keycloak, login } from '../auth'
import { RESTAURANT_API_URL } from '../api'
import { searchRestaurants } from '../restaurantSearch'
import type { RestaurantSearchResult } from '../restaurantSearch'
import './RestaurantSearch.css'

type SearchState =
    | { status: 'idle' }
    | { status: 'loading'; query: string }
    | { status: 'success'; query: string; results: RestaurantSearchResult[] }
    | { status: 'error'; message: string }

function safeWebsite(value: string | null) {
    if (!value) return null
    try {
        const url = new URL(value)
        return url.protocol === 'https:' || url.protocol === 'http:' ? url.href : null
    } catch { return null }
}

export default function RestaurantSearch() {
    const [query, setQuery] = useState('')
    const [state, setState] = useState<SearchState>({ status: 'idle' })
    const [selected, setSelected] = useState<RestaurantSearchResult | null>(null)
    const request = useRef<AbortController | null>(null)
    const details = useRef<HTMLElement | null>(null)
    const detailsTrigger = useRef<HTMLElement | null>(null)

    useEffect(() => () => request.current?.abort(), [])
    useEffect(() => { if (selected) details.current?.focus() }, [selected])

    function changeQuery(value: string) {
        request.current?.abort()
        setQuery(value)
        setSelected(null)
        setState({ status: 'idle' })
    }

    async function search(value: string) {
        request.current?.abort()
        const controller = new AbortController()
        request.current = controller
        const term = value.trim()
        setSelected(null)
        if (!term) { setState({ status: 'idle' }); return }
        if (!isLoggedIn()) {
            setState({ status: 'error', message: 'Logga in för att söka efter restauranger och maträtter.' })
            return
        }
        setState({ status: 'loading', query: term })
        try {
            try {
                await keycloak.updateToken(30)
            } catch {
                throw new Error('Din inloggning behöver förnyas. Logga in igen och försök på nytt.')
            }
            if (controller.signal.aborted) return
            const results = await searchRestaurants(term, {
                baseUrl: RESTAURANT_API_URL,
                accessToken: keycloak.token ?? '',
                signal: AbortSignal.any([controller.signal, AbortSignal.timeout(15_000)]),
            })
            if (!controller.signal.aborted) setState({ status: 'success', query: term, results })
        } catch (error) {
            if (!controller.signal.aborted) {
                setState({ status: 'error', message: error instanceof TypeError
                    ? 'Kunde inte kontakta restaurangtjänsten. Kontrollera anslutningen och försök igen.'
                    : error instanceof Error && error.name === 'TimeoutError'
                        ? 'Sökningen tog för lång tid. Försök igen.'
                        : error instanceof Error ? error.message : 'Sökningen misslyckades. Försök igen.' })
            }
        }
    }

    const website = selected ? safeWebsite(selected.website) : null
    return (
        <>
            <section className="crave-search-demo" aria-label="Sök restauranger och maträtter">
                <SearchField value={query} onChange={changeQuery} onSearch={search} />
                <p className="crave-search-status" role="status">
                    {state.status === 'loading' ? `Söker efter ”${state.query}”…`
                        : state.status === 'success' ? state.results.length === 0
                            ? `Inga restauranger hittades för ”${state.query}”. Prova en annan maträtt, mattyp eller ett restaurangnamn.`
                            : `${state.results.length} restauranger hittades för ”${state.query}”.`
                            : state.status === 'idle' ? 'Sök efter ett restaurangnamn, en maträtt eller en mattyp.' : ''}
                </p>
                {state.status === 'error' && <p className="crave-search-status" role="alert">{state.message}</p>}
                {!isLoggedIn() && <button type="button" className="primary" onClick={login}>Logga in för att söka</button>}
            </section>
            {state.status === 'success' && state.results.length > 0 && (
                <section className="restaurant-search-results" aria-labelledby="search-results-title">
                    <h2 id="search-results-title">Restauranger</h2>
                    <div className="restaurant-search-grid">
                        {state.results.map(restaurant => (
                            <RestaurantCard key={restaurant.id} restaurant={restaurant}
                                onShowDetails={() => {
                                    detailsTrigger.current = document.activeElement instanceof HTMLElement ? document.activeElement : null
                                    setSelected(restaurant)
                                }} />
                        ))}
                    </div>
                    {selected && (
                        <section ref={details} tabIndex={-1} className="restaurant-search-details" aria-labelledby="restaurant-details-title">
                            <h3 id="restaurant-details-title">{selected.name}</h3>
                            <p>{[selected.address, selected.city].filter(Boolean).join(', ') || 'Adress saknas'}</p>
                            {website && <a href={website} target="_blank" rel="noopener noreferrer">Besök restaurangens webbplats (ny flik)</a>}
                            <button type="button" onClick={() => {
                                setSelected(null)
                                detailsTrigger.current?.focus()
                            }}>Stäng information</button>
                        </section>
                    )}
                </section>
            )}
        </>
    )
}
