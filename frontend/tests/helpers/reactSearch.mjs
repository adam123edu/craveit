import { createElement, act } from 'react'

export async function mount(t, Component) {
    const host = document.createElement('div')
    document.body.append(host)
    const { createRoot } = await import('react-dom/client')
    const root = createRoot(host)
    await act(async () => root.render(createElement(Component)))
    t.after(async () => { await act(async () => root.unmount()); host.remove() })
    return host
}

export async function submit(host, text = 'pizza') {
    await act(async () => {
        const input = host.querySelector('input')
        Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, 'value').set.call(input, text)
        input.dispatchEvent(new window.Event('input', { bubbles: true }))
    })
    await act(async () => host.querySelector('form').dispatchEvent(new window.Event('submit', { bubbles: true, cancelable: true })))
}

