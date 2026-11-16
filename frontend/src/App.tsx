import HealthStatus from './components/HealthStatus'
import RestaurantSearch from './components/RestaurantSearch'
import ThemeSelector from './components/ThemeSelector'
import { isLoggedIn, login, logout, username } from './auth'

// Maträtterna som gungar på startsidan
const FOODS = ['🍔', '🍣', '🌮', '🍕', '🥗']

export default function App() {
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
                    Hitta restauranger efter namn, mattyp eller det du är sugen på.
                </p>
                <RestaurantSearch />
                <div className="foods" aria-hidden="true">
                    {FOODS.map((food, index) => (
                        <span key={food} style={{animationDelay: index * 0.2 + 's'}}>
                            {food}
                        </span>
                    ))}
                </div>
            </main>

            <footer className="footer">CraveIT © 2026</footer>
        </>
    )
}
