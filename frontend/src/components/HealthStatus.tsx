import { useEffect, useState } from 'react'
import { SERVICES, fetchHealth } from '../api'

// checking = väntar på svar, up = svarar UP, down = ingen kontakt
type Status = 'checking' | 'up' | 'down'

const STATUS_TEXT: Record<Status, string> = {
    checking: 'kollar…',
    up: 'online',
    down: 'offline',
}

// Hur ofta tjänsterna kollas igen, i millisekunder
const REFRESH_MS = 10000

// Visar en statusbricka med grön eller röd prick för varje mikrotjänst
export default function HealthStatus() {
    const [statuses, setStatuses] = useState<Record<string, Status>>({})

    useEffect(() => {
        function checkAll() {
            SERVICES.forEach((service) => {
                fetchHealth(service.url)
                    .then((health) => {
                        const status: Status = health.status === 'UP' ? 'up' : 'down'
                        setStatuses((previous) => ({ ...previous, [service.name]: status }))
                    })
                    .catch(() => {
                        setStatuses((previous) => ({ ...previous, [service.name]: 'down' }))
                    })
            })
        }

        checkAll()
        const timer = setInterval(checkAll, REFRESH_MS)
        // Stoppar omkollen när komponenten tas bort
        return () => clearInterval(timer)
    }, [])

    return (
        <ul className="health" aria-label="Status för mikrotjänsterna">
            {SERVICES.map((service) => {
                const status = statuses[service.name] ?? 'checking'
                return (
                    <li key={service.name} className={'health-item ' + status}>
                        <span className="dot" aria-hidden="true" />
                        <span className="health-name">{service.name}</span>
                        <span className="health-text">{STATUS_TEXT[status]}</span>
                    </li>
                )
            })}
        </ul>
    )
}