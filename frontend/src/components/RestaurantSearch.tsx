import { useEffect, useRef, useState } from 'react'
import SearchField from './SearchField'
import RestaurantCard from './RestaurantCard'
import { isLoggedIn, keycloak, login } from '../auth'
import { RESTAURANT_API_URL } from '../api'
import { searchRestaurants } from '../restaurantSearch'
import type { RestaurantSearchResult } from '../restaurantSearch'
import './RestaurantSearch.css'

import { executeSearch, emptySearchMessage, SearchError } from '../searchSupport'
import type { SearchState } from '../searchSupport'

function safeWebsite(value: string | null) {
    if (!value) return null
    try {
        const url = new URL(value)
        return url.protocol === 'https:' || url.protocol === 'http:' ? url.href : null
    } catch { return null }
}

export default function RestaurantSearch() {
    const [query, setQuery] = useState('')
    const [state, setState] = useState<SearchState<RestaurantSearchResult>>({ status: 'idle' })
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
        const outcome = await executeSearch(term, async (text, signal) => {
            try {
                await keycloak.updateToken(30)
            } catch {
                throw new SearchError('Din inloggning beh?ver f?rnyas. Logga in igen och f?rs?k p? nytt.')
            }
            signal.throwIfAborted()
            return searchRestaurants(text, {
                baseUrl: RESTAURANT_API_URL,
                accessToken: keycloak.token ?? '',
                signal,
            })
        }, { signal: controller.signal })
        if (controller.signal.aborted || outcome.status === 'cancelled') return
        if (outcome.status === 'success') setState({ ...outcome, query: term })
        else setState(outcome)
    }

    const website = selected ? safeWebsite(selected.website) : null
    return (
        <>
            <section className="crave-search-demo" aria-label="Sök restauranger och maträtter">
                <SearchField value={query} onChange={changeQuery} onSearch={search} />
                <p className="crave-search-status" role="status">
                    {state.status === 'loading' ? `Söker efter ”${state.query}”…`
                        : state.status === 'success' ? state.results.length === 0
                            ? emptySearchMessage(state.query)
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
