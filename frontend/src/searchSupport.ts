export type SearchState<T> =
    | { status: 'idle' }
    | { status: 'loading'; query: string }
    | { status: 'success'; query: string; results: T[] }
    | { status: 'error'; message: string }

export class SearchError extends Error {
    status?: number
    constructor(message: string, status?: number) {
        super(message)
        this.status = status
    }
}

export function httpSearchError(status: number) {
    return new SearchError(status === 401 || status === 403
        ? 'Din inloggning behöver förnyas. Logga in igen och försök på nytt.'
        : 'Sökningen kunde inte hämtas. Försök igen om en stund.', status)
}

export function searchErrorMessage(error: unknown, service = 'restaurangtjänsten'): string {
    if (error instanceof SearchError) return error.message
    if (error instanceof Error && error.name === 'TimeoutError') return 'Sökningen tog för lång tid. Försök igen.'
    if (error instanceof TypeError) return `Kunde inte kontakta ${service}. Kontrollera anslutningen och försök igen.`
    return 'Sökningen misslyckades. Försök igen.'
}

export function emptySearchMessage(query?: string) {
    return query?.trim()
        ? `Inga restauranger hittades för ”${query}”. Prova en annan maträtt, mattyp eller ett restaurangnamn.`
        : 'Inga resultat hittades. Prova att ändra dina sökvillkor.'
}

export async function readApiList<T>(response: Response, valid: (item: unknown) => boolean): Promise<T[]> {
    if (!response.ok) throw httpSearchError(response.status)
    let data: unknown
    try { data = await response.json() } catch {
        throw new SearchError('Servern skickade ett oväntat svar. Försök igen senare.')
    }
    if (!Array.isArray(data) || !data.every(valid)) {
        throw new SearchError('Servern skickade ett oväntat svar. Försök igen senare.')
    }
    return data as T[]
}

// Kriterierna kan vara text eller ett framtida filterobjekt. Ingen filtrering här.
export async function executeSearch<C, T>(criteria: C, load: (criteria: C, signal: AbortSignal) => Promise<T[]>, options: {
    signal: AbortSignal
    timeoutMs?: number
    service?: string
}): Promise<{ status: 'success'; results: T[] } | { status: 'error'; message: string } | { status: 'cancelled' }> {
    try {
        const signal = AbortSignal.any([options.signal, AbortSignal.timeout(options.timeoutMs ?? 15_000)])
        signal.throwIfAborted()
        // Race avslutar även om en framtida adapter inte respekterar signalen.
        let onAbort: () => void = () => {}
        const aborted = new Promise<never>((_resolve, reject) => {
            onAbort = () => reject(signal.reason)
            signal.addEventListener('abort', onAbort, { once: true })
        })
        try {
            const results = await Promise.race([load(criteria, signal), aborted])
            return options.signal.aborted ? { status: 'cancelled' } : { status: 'success', results }
        } finally { signal.removeEventListener('abort', onAbort) }
    } catch (error) {
        return options.signal.aborted ? { status: 'cancelled' }
            : { status: 'error', message: searchErrorMessage(error, options.service) }
    }
}
