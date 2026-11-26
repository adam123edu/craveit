import RestaurantDetails from './RestaurantDetails'
import { guestResults } from '../restaurantViews'
import { RESTAURANT_API_URL } from '../api'
import { useEffect, useRef, useState } from 'react'
import RestaurantCard from './RestaurantCard'
import { selectResultImages } from '../imageSupport'
import { isLoggedIn, keycloak, login } from '../auth'
import { executeSearch, SearchError } from '../searchSupport'
import { budgets, getRecommendations } from '../recommendations'
import type { Allergen, Recommendation, RecommendationRequest } from '../recommendations'
import './QuestionFlow.css'

const warning = 'Rekommendationerna baseras på tillgänglig information. Vi kan inte garantera att maträtterna är fria från allergener. Kontrollera alltid med restaurangen innan du beställer.'
const titles = ['Vad är du sugen på?', 'Var vill du äta?', 'Vad är din budget?', 'Har du några allergier eller kostpreferenser?', 'Vilka allergier eller kostpreferenser har du?', 'Dina rekommendationer']
type Answers = { query: string; city: RecommendationRequest['city'] | ''; budget: number | null; hasAllergies: boolean | null; allergens: Allergen[] }
export default function QuestionFlow() {
    const [restored] = useState<Answers | null>(() => {
        try {
            const raw = window.sessionStorage.getItem('craveit-login-search')
            if (!raw || !isLoggedIn()) return null
            const v = JSON.parse(raw)
            if (v.expires <= Date.now() || typeof v.answers.query !== 'string' || !['Stockholm','Uppsala'].includes(v.answers.city) || !budgets.includes(v.answers.budget) || !Array.isArray(v.answers.allergens)) return null
            return v.answers
        } catch { return null }
    })
    useEffect(() => { try { window.sessionStorage.removeItem('craveit-login-search') } catch { /* lagring kan vara blockerad */ } }, [])

    const [answers, setAnswers] = useState<Answers>(restored ?? { query: '', city: '', budget: null, hasAllergies: null, allergens: [] })
    const [step, setStep] = useState(restored ? 3 : 0)
    const [results, setResults] = useState<Recommendation[]>([])
    const [message, setMessage] = useState('')
    const [error, setError] = useState('')
    const [loading, setLoading] = useState(false)
    const [detail, setDetail] = useState<Recommendation | null>(null)
    const controller = useRef<AbortController | null>(null)
    const busy = useRef(false)
    const heading = useRef<HTMLHeadingElement>(null)
    useEffect(() => { heading.current?.focus() }, [step])
    useEffect(() => () => controller.current?.abort(), [])
    function change(patch: Partial<Answers>) { setAnswers(a => ({ ...a, ...patch })); setResults([]); setError(''); setMessage('') }
    function back() { controller.current?.abort(); busy.current = false; setLoading(false); setStep(s => s === 5 ? 0 : Math.max(0, s - 1)); if (step === 5) { setAnswers({ query: '', city: '', budget: null, hasAllergies: null, allergens: [] }); setResults([]); setMessage('') }; setError('') }
    const valid = step === 0 ? !!answers.query.trim() && answers.query.trim().length <= 300 : step === 1 ? !!answers.city : step === 2 ? answers.budget !== null : step === 3 ? answers.hasAllergies !== null : answers.allergens.length > 0
    async function next() {
        if (!valid || busy.current) return
        if (step < 3 || (step === 3 && answers.hasAllergies)) { setStep(step + 1); return }
        if (!answers.city || answers.budget === null) return
        const body: RecommendationRequest = { query: answers.query.trim(), city: answers.city, maxPrice: answers.budget, allergens: answers.hasAllergies ? [...answers.allergens] : [] }
        const request = new AbortController(); controller.current = request; busy.current = true
        setStep(5); setLoading(true); setResults([]); setError(''); setMessage('')
        const outcome = await executeSearch(body, async (payload, signal) => {
            if (!isLoggedIn()) return guestResults(payload, RESTAURANT_API_URL, signal)
            try { await keycloak.updateToken(30) } catch { throw new SearchError('Din inloggning behöver förnyas. Logga in igen.') }
            const response = await getRecommendations(payload, import.meta.env.VITE_AI_API_URL || 'http://localhost:8081', keycloak.token ?? '', signal)
            if (!signal.aborted) setMessage(response.message ?? '')
            if (response.message) return guestResults(payload, RESTAURANT_API_URL, signal)
            return response.recommendations
        }, { signal: request.signal, service: 'AI-tjänsten', timeoutMs: 30000 })
        if (request.signal.aborted) return
        busy.current = false; setLoading(false)
        if (outcome.status === 'success') setResults(outcome.results)
        if (outcome.status === 'error') setError(outcome.message)
    }
    function signIn() {
        try { window.sessionStorage.setItem('craveit-login-search', JSON.stringify({ answers, expires: Date.now() + 10 * 60 * 1000 })) } catch { setError('Kunde inte spara val tillfälligt.'); return }
        login()
    }
    const resultImages = selectResultImages(results)

    if (detail) return <RestaurantDetails restaurant={detail} onBack={() => setDetail(null)} />
    const choice = (label: string, active: boolean, action: () => void) => <button type="button" aria-pressed={active} onClick={action}>{label}</button>
    return <section className="question-flow" aria-labelledby="flow-title">
        {step < 5 && <p className="flow-progress">Steg {Math.min(step + 1, 4)} av 4</p>}
        <h2 id="flow-title" ref={heading} tabIndex={-1}>{titles[step]}</h2>
        <form onSubmit={e => { e.preventDefault(); void next() }}>
            {step === 0 && <input aria-label="Vad är du sugen på?" placeholder="Pizza, sushi, italienskt…" value={answers.query} maxLength={300} onChange={e => change({ query: e.target.value })} />}
            <div className="flow-choices">
                {step === 1 && (['Stockholm', 'Uppsala'] as const).map(city => <span key={city}>{choice(city, answers.city === city, () => change({ city }))}</span>)}
                {step === 2 && budgets.map((budget, i) => <span key={budget}>{choice(['0–200 kr', '200–500 kr', '500–1000 kr', '1000+ kr'][i], answers.budget === budget, () => change({ budget }))}</span>)}
                {step === 3 && <>{choice('Ja', answers.hasAllergies === true, () => change({ hasAllergies: true }))}{choice('Nej', answers.hasAllergies === false, () => change({ hasAllergies: false, allergens: [] }))}</>}
            </div>
            {step === 4 && <><div className="flow-choices">{(['gluten', 'laktos', 'vegetariskt', 'nötter', 'skaldjur'] as const).map((value, i) => <span key={value}>{choice(['Gluten', 'Laktos', 'Vegetariskt', 'Nötter', 'Skaldjur'][i], answers.allergens.includes(value), () => change({ allergens: answers.allergens.includes(value) ? answers.allergens.filter(a => a !== value) : [...answers.allergens, value] }))}</span>)}</div><p className="flow-warning">{warning}</p></>}
            {step === 5 && <>
                <p role="status">{loading ? 'Hämtar rekommendationer…' : !error && !results.length ? 'Inga restauranger hittades. Gå tillbaka och ändra dina val.' : ''}</p>
                {error && <p role="alert">{error}</p>}{message && <p role="status">{message}</p>}
                {!isLoggedIn() && <><p>Vill du ha mer personliga AI-rekommendationer?</p><p>Logga in för att få restaurangförslag som bättre matchar dina önskemål.</p><button type="button" onClick={signIn}>Logga in</button></>}
                <div className="flow-results">{results.map((r, i) => <div key={r.id}><RestaurantCard restaurant={r} resultImageUrl={resultImages[i]} onShowDetails={() => setDetail(r)} />{r.reason && <p>{r.reason}</p>}</div>)}</div>
            </>}
            <nav className="flow-navigation" aria-label="Frågenavigation">{step > 0 && <button type="button" onClick={back}>Tillbaka</button>}{step < 5 && <button className="primary" type="submit" disabled={!valid}>{step === 4 || (step === 3 && answers.hasAllergies === false) ? 'Visa resultat' : 'Nästa'}</button>}</nav>
        </form>
    </section>
}
