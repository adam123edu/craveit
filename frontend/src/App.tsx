import HealthStatus from './components/HealthStatus'
import RestaurantSearch from './components/RestaurantSearch'
import ThemeSelector from './components/ThemeSelector'
import { isLoggedIn, login, logout, username } from './auth'
import './layout.css'

function BrandMark() {
    return <svg viewBox="0 0 100 90" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" aria-hidden="true">
        <path d="M12 74h76M18 68a32 32 0 0 1 64 0M46 35a4 4 0 0 1 8 0M48 22c-7-7 7-9 1-17M59 25c-6-7 7-9 2-16" />
    </svg>
}

export default function App() {
    return (
        <>
            <header className="topbar">
                <span className="logo">
                    <BrandMark /> CraveIt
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
                <div className="hero-brand" aria-hidden="true"><BrandMark /><span>CraveIt</span></div>
                <h1>
                    <span className="slogan-line">Från <em>”Vad är jag sugen på?”</em></span>{' '}
                    <span className="slogan-line">till <em>”Här vill jag äta!”</em></span>
                </h1>
                <RestaurantSearch />
            </main>

            <footer className="footer">CraveIt © 2026 · Stockholm & Uppsala</footer>
        </>
    )
}
