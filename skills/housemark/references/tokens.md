# Tokens — color, type, space

The whole point of a token layer is that a component never names a raw value. It names a role (`--surface-alt`, `--content-secondary`), and the theme decides what that role looks like. That is what makes dark mode, a brand swap, and a contrast fix one-line changes instead of a find-and-replace.

## Color in OKLCH

`oklch(L C H)` — lightness 0–1, chroma 0–~0.4, hue 0–360°.

Why it is worth the unfamiliarity: **L is perceptual.** In HSL, `hsl(60 100% 50%)` (yellow) and `hsl(240 100% 50%)` (blue) claim the same lightness and are wildly different to the eye, so an HSL palette drifts as soon as you change a hue. In OKLCH, every color at `L 0.45` carries the same visual weight. You can build a palette by picking a lightness ladder once and then varying only hue and chroma, and it stays balanced.

Practical consequences:

- **A theme is a lightness ladder.** Decide the ladder (e.g. 0.99 / 0.96 / 0.90 / 0.60 / 0.40 / 0.20) and keep it across the whole palette.
- **Dark mode is not an inversion.** Invert the lightness *ladder*, then **drop chroma by roughly a third** — the same chroma that reads as a subtle tint on white glows unpleasantly on a dark surface — and re-derive borders separately, since a border that was `L 0.90` on white is not `L 0.10` on black; it is closer to `L 0.22`.
- **Neutrals carry a little chroma of the brand hue.** `oklch(0.99 0.01 240)` instead of pure white makes the whole surface feel intentional. Keep chroma at 0.005–0.02; above that it stops being a neutral.
- **Contrast still needs checking.** OKLCH makes lightness comparable, but WCAG contrast is computed in sRGB. Roughly, an L-difference of ~0.45 clears 4.5:1 for neutrals — treat that as a starting guess, then verify.
- **Alpha:** `oklch(0.60 0.15 45 / 0.12)`. Prefer this over a hardcoded `rgba()` so a brand change carries through.

### The role set

Nine roles cover nearly everything. Add more only when a component genuinely needs a role no existing one describes.

```css
:root {
  color-scheme: light dark;

  /* surfaces, back to front */
  --surface:        oklch(0.99 0.010 240);
  --surface-alt:    oklch(0.96 0.010 240);   /* sections, table stripes, insets */
  --surface-raised: oklch(1.00 0      0  );  /* cards above surface-alt */

  /* text, by importance */
  --content:        oklch(0.20 0.020 240);
  --content-muted:  oklch(0.45 0.020 240);   /* secondary copy, labels */
  --content-faint:  oklch(0.62 0.015 240);   /* metadata; check 4.5:1 before body use */

  /* lines */
  --border:         oklch(0.90 0.010 240);
  --border-strong:  oklch(0.78 0.012 240);   /* hover, focused inputs */

  /* one accent */
  --accent:         oklch(0.55 0.150 260);
  --accent-hover:   oklch(0.48 0.150 260);
  --accent-contrast:oklch(0.99 0     0  );   /* text on --accent */
  --accent-wash:    oklch(0.55 0.150 260 / 0.10);

  /* status — hues fixed by convention, lightness from the ladder */
  --danger:  oklch(0.55 0.19 27);
  --warning: oklch(0.70 0.15 75);
  --success: oklch(0.58 0.13 150);
}

:root.dark, :root[data-theme="dark"] {
  --surface:        oklch(0.14 0.015 240);
  --surface-alt:    oklch(0.18 0.015 240);
  --surface-raised: oklch(0.21 0.015 240);

  --content:        oklch(0.97 0.008 240);
  --content-muted:  oklch(0.76 0.010 240);
  --content-faint:  oklch(0.60 0.010 240);

  --border:         oklch(0.26 0.012 240);
  --border-strong:  oklch(0.40 0.014 240);

  --accent:         oklch(0.68 0.130 260);   /* lighter + less chroma than light mode */
  --accent-hover:   oklch(0.75 0.130 260);
  --accent-contrast:oklch(0.14 0.015 240);
  --accent-wash:    oklch(0.68 0.130 260 / 0.14);

  --danger:  oklch(0.68 0.16 27);
  --warning: oklch(0.78 0.13 75);
  --success: oklch(0.70 0.11 150);
}
```

Note that the accent *inverts direction* between themes: a dark accent on light, a light accent on dark. Reusing one accent value across both themes is the most common source of a dark mode that fails contrast.

### Wiring into Tailwind

CDN build (`tailwind.config` inline):

```js
tailwind.config = {
  darkMode: 'class',
  theme: { extend: { colors: {
    surface: { DEFAULT: 'var(--surface)', alt: 'var(--surface-alt)', raised: 'var(--surface-raised)' },
    content: { DEFAULT: 'var(--content)', muted: 'var(--content-muted)', faint: 'var(--content-faint)' },
    border:  { DEFAULT: 'var(--border)', strong: 'var(--border-strong)' },
    accent:  { DEFAULT: 'var(--accent)', hover: 'var(--accent-hover)', contrast: 'var(--accent-contrast)' },
  }}}
};
```

Tailwind v4 declares the same thing in CSS with `@theme`, which is cleaner in a real project:

```css
@theme {
  --color-surface: var(--surface);
  --color-content: var(--content);
  --color-accent:  var(--accent);
}
```

Either way, components write `bg-surface-alt text-content-muted border-border`. No component ever writes an `oklch()` literal.

## Theme switching without a flash

The class must be on `<html>` before first paint, which means a small blocking script in `<head>` — before the stylesheet, not deferred:

```html
<script>
  (function () {
    var t = localStorage.getItem('theme');
    var dark = t === 'dark' || (!t && matchMedia('(prefers-color-scheme: dark)').matches);
    document.documentElement.classList.toggle('dark', dark);
  })();
</script>
```

Three details that are usually missed: give the toggle `aria-pressed` so it announces state; do not transition `background-color` on `body` when the theme flips (a 400ms cross-fade of the entire page reads as a bug — transition the toggle, not the world); and in Artifacts the viewer's theme arrives as `data-theme` on the root or as nothing at all, so read `references/targets.md` before assuming `localStorage`.

## Type

### Scale

Fluid, via `clamp(min, preferred, max)`. The middle term should mix `vw` with a `rem` floor so the text still scales with the user's font-size setting:

```css
--text-display: clamp(2.75rem, 5vw + 1rem, 5.5rem);
--text-h1:      clamp(2rem,   3vw + 1rem, 3.25rem);
--text-h2:      clamp(1.5rem, 1.5vw + 1rem, 2.25rem);
--text-h3:      clamp(1.25rem, 0.5vw + 1rem, 1.5rem);
--text-body:    clamp(1rem, 0.25vw + 0.95rem, 1.125rem);
--text-small:   0.875rem;
--text-micro:   0.75rem;
```

Display type takes negative tracking (−0.02em to −0.04em) because letterforms look loose at size. Body takes none. Small caps-height labels take *positive* tracking if they exist at all — but see the eyebrow entry in `ai-tells.md` first.

Ceiling: `6rem` on display. Above that, type stops being read and starts being looked at, which is only sometimes what you want.

### Thai + Latin

Thai has no capital height, tall ascenders, and descending loops that collide at Latin leading. Three adjustments:

```css
:root {
  --font-latin: 'Inter', system-ui, sans-serif;
  --font-thai:  'IBM Plex Sans Thai', 'Noto Sans Thai', sans-serif;
  --font-sans:  var(--font-latin), var(--font-thai);   /* Latin first: Thai face fills Thai glyphs */
  --font-mono:  ui-monospace, 'SF Mono', Menlo, monospace;
}
:lang(th), .th { font-family: var(--font-thai); line-height: 1.75; letter-spacing: 0; }
```

- **Order matters.** Latin font first in the stack; the browser falls through to the Thai face for Thai codepoints. Reversed, Thai fonts' mediocre Latin glyphs get used for everything.
- **Leading:** Thai needs ~1.7–1.8 for body where Latin wants 1.5–1.6.
- **Never track Thai out.** Positive letter-spacing breaks the visual connection between a base character and its vowel/tone marks.
- **No `text-transform: uppercase` on Thai** — it does nothing, and the rule usually leaks onto mixed-script strings.
- Good pairings: Inter + IBM Plex Sans Thai (neutral, the default), Geist/Satoshi + Anuphan (sharper, more product-like), Instrument Serif + Sarabun (editorial). Self-host in a real project; Google Fonts CDN is fine for a single file or an Artifact.

### Numbers

```css
.tnum, table, [data-metric], .queue-number { font-variant-numeric: tabular-nums; }
```

Apply to anything that updates in place or aligns in a column. Add `slashed-zero` for anything read aloud or transcribed — IDs, reference codes, queue tickets.

## Space

Base-4, used as a scale with meaning attached:

| Step | Use |
|---|---|
| 4px | icon-to-label, inside a chip |
| 8px | label-to-input, items in a tight list |
| 12–16px | inside a card, between related rows |
| 24px | between cards, grid gutters |
| 48px | between blocks within a section |
| 96–128px | between sections |

Two rules that do most of the work: **more space above a heading than below it** (a heading belongs to the content that follows), and **the gap between groups must clearly exceed the gap inside them** — a 24px inner gap with a 32px outer gap reads as one undifferentiated field.

## Browser surfaces

Cheap, and almost never done:

```css
::selection { background: var(--accent-wash); color: var(--content); }
:root { caret-color: var(--accent); accent-color: var(--accent); }
:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; border-radius: 2px; }
a { text-underline-offset: 0.18em; text-decoration-thickness: from-font; }
* { scrollbar-color: var(--border-strong) transparent; scrollbar-width: thin; }
html { -webkit-font-smoothing: antialiased; -moz-osx-font-smoothing: grayscale; }
```
