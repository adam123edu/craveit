import { useState } from 'react'
import HealthStatus from './components/HealthStatus'
import SearchField from './components/SearchField'
import ThemeSelector from './components/ThemeSelector'
import RestaurantCardDemo from './components/RestaurantCardDemo'
import { isLoggedIn, login, logout, username } from './auth'

// Maträtterna som gungar på startsidan
const FOODS = ['🍔', '🍣', '🌮', '🍕', '🥗']

export default function App() {
    const [query, setQuery] = useState('')
    const [submittedQuery, setSubmittedQuery] = useState('')

    return (
        <>
            <header className="topbar">
                <span className="logo">
                    <span aria-hidden="true">🍽️</span> Crave<span className="logo-accent">IT</span>
                </span>
                <div className="topbar-right">
                    <ThemeSelector />
                    <HealthStatus/>
                    {isLoggedIn() ? (
                        <button onClick={logout}>Logga ut {username()}</button>
                    ) : (
                        <button className="primary" onClick={login}>Logga in</button>
                    )}
                </div>
            </header>

            <main className="hero">
                <p className="badge">AI-tips på restauranger i Stockholm och Uppsala</p>
                <h1>
                    Från <em>”Vad är jag sugen på?”</em> till <em>”Här vill jag äta!”</em>
                </h1>
                <p className="lead">
                    Snart kan du skriva vad du är sugen på, din budget och var du är.
                    CraveIT hittar stället åt dig.
                </p>
                <section className="crave-search-demo" aria-label="Prova matsökningen">
                    <SearchField
                        value={query}
                        onChange={value => {
                            setQuery(value)
                            setSubmittedQuery('')
                        }}
                        onSearch={setSubmittedQuery}
                    />
                    <p className="crave-search-status" role="status">
                        {submittedQuery
                            ? `Du söker efter ”${submittedQuery}”. Sökningen är inte ansluten ännu, så inga restaurangresultat visas.`
                            : 'Prova sökfältet. Restaurangsökningen kommer senare.'}
                    </p>
                </section>
                <div className="foods" aria-hidden="true">
                    {FOODS.map((food, index) => (
                        <span key={food} style={{animationDelay: index * 0.2 + 's'}}>
                            {food}
                        </span>
                    ))}
                </div>
                <RestaurantCardDemo />
            </main>

            <footer className="footer">CraveIT © 2026</footer>
        </>
    )
}
