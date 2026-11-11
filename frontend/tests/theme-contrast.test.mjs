import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { test } from 'node:test'

const css = readFileSync(new URL('../src/index.css', import.meta.url), 'utf8')
const blocks = [...css.matchAll(/:root(?:\[data-theme='dark'\])?\s*\{([^}]+)/g)]
const colors = {}

function luminance(hex) {
    const [r, g, b] = hex.slice(1).match(/../g)
        .map(value => parseInt(value, 16) / 255)
        .map(value => value <= 0.04045 ? value / 12.92 : ((value + 0.055) / 1.055) ** 2.4)
    return r * 0.2126 + g * 0.7152 + b * 0.0722
}

for (const [index, block] of blocks.entries()) {
    for (const match of block[1].matchAll(/--([\w-]+):\s*(#[\da-f]{6})/g)) {
        colors[match[1]] = match[2]
    }
    const theme = { ...colors }
    test(`${index === 0 ? 'Light' : 'Dark'} text and controls meet contrast thresholds`, () => {
        const pairs = [
            ['text', 'bg', 4.5],
            ['text', 'surface', 4.5],
            ['text', 'input-bg', 4.5],
            ['muted', 'bg', 4.5],
            ['muted', 'surface', 4.5],
            ['muted', 'input-bg', 4.5],
            ['accent', 'bg', 4.5],
            ['on-accent', 'accent', 4.5],
            ['on-accent', 'accent-hover', 4.5],
            ['focus', 'surface', 3],
            ['focus', 'bg', 3],
            ['input-border', 'input-bg', 3],
        ]
        for (const [foreground, background, minimum] of pairs) {
            const a = luminance(theme[foreground])
            const b = luminance(theme[background])
            const ratio = (Math.max(a, b) + 0.05) / (Math.min(a, b) + 0.05)
            assert.ok(ratio >= minimum, `${foreground}/${background}: ${ratio.toFixed(2)} < ${minimum}`)
        }
    })
}
