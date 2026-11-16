import { useId, useRef } from 'react'
import type { FormEvent } from 'react'
import './SearchField.css'

type SearchFieldProps = {
    value: string
    onChange: (value: string) => void
    onSearch: (query: string) => void
}

// Föräldern äger värdet och bestämmer vad en sökning ska göra.
export default function SearchField({ value, onChange, onSearch }: SearchFieldProps) {
    const id = useId()
    const inputRef = useRef<HTMLInputElement>(null)

    function submit(event: FormEvent<HTMLFormElement>) {
        event.preventDefault()
        const query = value.trim()
        if (query) onSearch(query)
    }

    function clear() {
        onChange('')
        inputRef.current?.focus()
    }

    return (
        <form className="crave-search" role="search" aria-label="Sök efter mat" onSubmit={submit}>
            <label htmlFor={id}>Vad är du sugen på?</label>
            <p id={`${id}-hint`} className="crave-search-hint">
                Ett restaurangnamn, en maträtt eller ett kök – till exempel hamburgare, pizza, sushi eller italienskt.
            </p>
            <div className="crave-search-controls">
                <div className="crave-search-input-wrap">
                    <svg className="crave-search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" aria-hidden="true">
                        <circle cx="10.5" cy="10.5" r="6.5" />
                        <path d="m16 16 4 4" />
                    </svg>
                    <input
                        ref={inputRef}
                        id={id}
                        type="search"
                        value={value}
                        onChange={event => onChange(event.target.value)}
                        onKeyDown={event => {
                            if (event.key === 'Escape') {
                                event.preventDefault()
                                clear()
                            }
                        }}
                        placeholder="Vad är du sugen på?"
                        aria-describedby={`${id}-hint`}
                        maxLength={200}
                        enterKeyHint="search"
                    />
                    {value && (
                        <button type="button" className="crave-search-clear" aria-label="Rensa söktexten" onClick={clear}>
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" aria-hidden="true">
                                <path d="m6 6 12 12M6 18 18 6" />
                            </svg>
                        </button>
                    )}
                </div>
                <button className="crave-search-submit" type="submit" disabled={!value.trim()}>Sök</button>
            </div>
        </form>
    )
}
