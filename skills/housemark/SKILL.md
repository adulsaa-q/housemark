---
name: frontend-2026
description: "Q's standing frontend standard — the technical floor and the anti-AI-slop rules that make a UI read as a real tech-company product (Linear/Stripe/Vercel register) instead of an AI-generated page. Use whenever building, redesigning, or reviewing any web UI: landing page, dashboard, queue/kiosk display, admin panel, single HTML file, Next.js app, or a Claude Artifact. Trigger it even when the user only says 'ทำหน้าเว็บ', 'ทำ dashboard', 'ปรับหน้านี้ให้สวยขึ้น', 'ดูเหมือน AI ทำ', 'ทำให้ดู pro/ดูเป็นบริษัท tech', or pastes HTML/JSX and asks for improvement. Supplies OKLCH theming, fluid type, Thai+Latin font pairing, tabular numerals, container queries, :has(), View Transitions, scroll-driven animation, and live-region accessibility. Composes with the impeccable skill: this one owns the technical floor and the tells list, impeccable owns process and craft direction. Not for backend, data pipelines, or non-UI work."
---

# Frontend 2026 — the standing house floor

This is Q's answer to one recurring problem: **AI-built interfaces look AI-built.** Not because any single rule was broken, but because the model reaches for the same defaults every time — same card grid, same centered stack, same gradient headline, same fade-up on every section. The result is competent and anonymous.

This skill fixes that from two directions. It pins a **technical floor** (things that are objectively better and never need re-arguing), and it names the **tells** (patterns that mark a page as machine-made) so you can spot yourself reaching for them.

It does not pick the design direction. That is the brief's job, and — when it is installed — impeccable's job.

## How this fits with impeccable

If the `impeccable` skill is available, use it. It owns the process: routing, sub-commands (`shape`, `critique`, `audit`, `polish`, `animate`, …), the craft floor, and the finish review. Do not restate or replace it.

This skill is the layer underneath:

| Concern | Owner |
|---|---|
| What we are building, for whom, in what mode | impeccable (`new-work`, `shape`, modes) |
| Visual direction, typographic voice, the world | impeccable + the brief |
| Verification passes, finish review | impeccable |
| OKLCH tokens, fluid type, Thai/Latin pairing | **this skill** — `references/tokens.md` |
| Platform features (`:has()`, View Transitions, container queries, scroll-driven) | **this skill** — `references/native-css.md` |
| The AI-tells list and its antidotes | **this skill** — `references/ai-tells.md` |
| Live data surfaces: queue displays, dashboards, kiosks | **this skill** — `references/operate.md` |
| Delivery shape: single HTML, Next.js, Artifact | **this skill** — `references/targets.md` |

Where they overlap they agree, because both are describing the same thing: impeccable's craft floor bans the aesthetic tells; this skill's `ai-tells.md` explains *why they read as machine-made*, which is what makes them resistible. When they genuinely conflict, **impeccable's craft floor wins on taste; this skill wins on mechanics.** A pinned brief from the user beats both.

If impeccable is not installed, this skill stands alone — but then you also carry the direction work yourself: decide the mode (persuade / operate / read / experience), decide the visual world, and inspect the result once in a batched pass instead of polishing in a loop.

## Before writing code

Three decisions, in order. Skipping them is what produces generic output — a page with no decisions in it looks like every other page with no decisions in it.

1. **The use scene.** Who is looking, where, on what, under what light, for how long. A wall-mounted queue display at 3m and an analyst's dashboard at 60cm need opposite type scales, and the scene — not category habit — decides light or dark.
2. **One organizing idea.** What makes this page this page and not a template: an unusual grid, a real dataset shown at full density, one authored motion moment, a distinctive type pairing, a genuine product image. Name it out loud. If nothing comes, you are about to build a template.
3. **The accent budget.** Pick one accent hue and one place per screen where it may appear at full strength. Everything else is surface, border, and text. Restraint is the difference between "designed" and "themed".

Then read `references/ai-tells.md` before the first line of markup, and keep it in mind while writing rather than auditing against it afterward.

## The technical floor

These are not stylistic preferences. Each one is either measurably correct or fixes a real failure, so they hold across every direction, every brand, every output target.

**Color — OKLCH, with tokens.** Define every structural color as an `oklch()` custom property on `:root`, redefine only what changes for dark. Perceptual lightness is the whole point: `oklch(0.45 …)` and `oklch(0.46 …)` read as the same weight across every hue, so a palette stays balanced when the brand hue changes. Hex and `rgb()` are fine for a one-off decorative value, never for the theme. Full system: `references/tokens.md`.

**Type.** Fluid sizing with `clamp()` rather than breakpoint jumps — a heading that snaps at 768px is a heading nobody sized for 800px. Body measure 65–75ch. Negative tracking on display sizes, none on body. `text-wrap: balance` on headings, `pretty` on paragraphs. `-webkit-font-smoothing: antialiased` globally.

**Numbers.** Anything that changes in place or stacks in a column — queue numbers, metrics, timers, table cells, prices — gets `font-variant-numeric: tabular-nums`. Proportional digits jitter on every update, and it reads as cheap even to people who cannot name why.

**Thai + Latin.** Thai script has taller ascenders and no capital height, so a Latin-tuned line-height crushes it. Pair a Thai face explicitly, give Thai text more leading, and never let the browser fall back silently. `references/tokens.md` carries the pairing and the sizing offsets.

**Spacing.** A base-4 scale, used as a scale — tight inside a group, generous between groups, more space above a heading than below it. Even rhythm everywhere is not neutrality, it is the absence of hierarchy.

**Motion.** Respect `prefers-reduced-motion` with a real reduced path, not `animation: none` on everything. One authored moment per surface beats an entrance on every section. Exponential ease-out from an already-visible default state — content that starts at `opacity: 0` and waits for JS is content that sometimes never appears.

**Accessibility, minimum.** Visible focus rings themed from the palette (never `outline: none` without a replacement). Body text ≥4.5:1, large text ≥3:1 — verify in both themes, since dark mode is where contrast quietly fails. Any region whose text changes without user action gets `aria-live` (see `references/operate.md`). Every control reachable and operable by keyboard.

**Browser surfaces.** Selection color, caret, scrollbars, focus ring, underline offset. These ship with defaults belonging to no design system, and theming them is the cheapest signal that a page was built rather than assembled.

## Platform features — use them when they earn it

`references/native-css.md` covers `@container`, `:has()`, View Transitions, `animation-timeline: view()`, `popover`, anchor positioning, and `field-sizing`, each with its progressive-enhancement guard.

The rule for all of them: **native CSS replaces JavaScript only where the JavaScript was doing presentation.** Do not route real application state through `:has()` to feel clever. Do not ship a scroll-driven animation as the only path to visible content — wrap it in `@supports` so browsers without it show the content, not a blank page. A View Transition on a card that moves between DOM positions is worth it; one on a static page is a costume.

## Delivery

Read `references/targets.md` for the target in play. The floor above holds in all of them; what changes is how tokens are declared and what is available.

- **Single HTML + Tailwind CDN** — fast to hand someone, works from a file. Tokens as CSS custom properties in `<style>`, mapped through `tailwind.config`.
- **React / Next + Tailwind** — same tokens, declared once in the stylesheet; components consume them by semantic name, never by raw value.
- **Claude Artifact** — a CSP-constrained sandbox with its own theme contract. `targets.md` has the specifics; get them wrong and the page renders unstyled or unthemed.
- **Operate surfaces** (queue displays, dashboards, kiosks) — `references/operate.md`.

## Presets

`assets/presets/` holds brand presets. `acme.md` is a fictional example of a palette and font pairing. A preset supplies palette, fonts, and any hard brand constraint; it never supplies layout. Load one only when the work is for that brand — the floor above is brand-neutral by design. Copy `acme.md` and replace its values for a real brief.

`assets/starter.html` is a deliberately plain single-file starting point: tokens, theme switching that survives reload without a flash, Thai/Latin pairing, focus and selection theming, reduced-motion handling. It has no visual personality on purpose. That part is yours to decide, not to inherit.
