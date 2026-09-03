# Platform features

Everything here is baseline in current browsers. The reason to use it is not novelty — it is that each one deletes JavaScript that was only ever doing presentation, and presentation logic in JS is where layout bugs, hydration mismatches, and blank first paints come from.

The counter-rule matters just as much: **do not route application state through CSS to feel clever.** If a human needs to reason about the state, or a test needs to assert it, it belongs in code.

## Container queries — `@container`

A component should respond to *its own* width, not the viewport's. The same card in a sidebar and in a main column has the same viewport and needs different layouts; media queries cannot express that, which is why component libraries end up with `size="sm"` props that the parent has to remember to pass.

```css
.card-grid { container-type: inline-size; container-name: grid; }

@container grid (min-width: 32rem) {
  .card { display: grid; grid-template-columns: auto 1fr; gap: 1rem; }
}
```

`cqi` units (1% of the container's inline size) let type scale to the container too: `font-size: clamp(1rem, 4cqi, 1.5rem)`.

Note `container-type: inline-size` makes the element a containment context, which means its children can no longer influence its width. That is usually what you want and occasionally a surprise.

Media queries still own page-level structure — sidebar present or not, single column or two. Container queries own everything inside a component.

## `:has()` — the parent selector

Its real value is expressing relationships that previously needed a JS class toggle:

```css
/* form row turns on error styling because it contains an invalid field */
.field:has(:user-invalid) { border-color: var(--danger); }

/* label a card as selected from the radio inside it */
.option:has(:checked) { border-color: var(--accent); background: var(--accent-wash); }

/* page-level: lock scroll while a dialog is open, no JS class */
body:has(dialog[open]) { overflow: hidden; }
```

The dim-siblings-on-hover pattern (`.grid:has(.card:hover) .card:not(:hover) { opacity: .3 }`) is genuinely nice **once**, on a surface where comparing items is the task. Applied to every grid on a page it becomes a tic, and on a dashboard being scanned it actively fights the user. It also does nothing on touch, so it can never be the only affordance.

Cost: `:has()` invalidation is not free on very large subtrees. Scope it (`.grid:has(...)`, not `body:has(...)`) when the tree is deep.

## View Transitions

For an element that genuinely moves between two DOM states — a queue ticket going from Waiting to Serving, a list item promoted to a detail view, a filtered grid reordering. The browser captures before and after and morphs between them.

```css
@view-transition { navigation: auto; }   /* cross-document, MPA */

.ticket { view-transition-name: attr(data-id type(<custom-ident>)); }
::view-transition-old(*), ::view-transition-new(*) { animation-duration: 260ms; }

@media (prefers-reduced-motion: reduce) {
  ::view-transition-group(*) { animation: none; }
}
```

```js
if (document.startViewTransition) {
  document.startViewTransition(() => applyStateChange());
} else {
  applyStateChange();
}
```

Three constraints that bite:

1. **`view-transition-name` must be unique at any moment.** Two elements sharing a name silently skips the transition. Derive it from a record id.
2. **The callback must be synchronous state application.** Do the fetch first, then start the transition with the result in hand — awaiting inside it freezes the page under a snapshot.
3. **The fallback is not a broken page**, it is an instant update. Always run the update either way.

Not worth it for: hover states, a static page, anything under ~150ms of perceived work.

## Scroll-driven animation — `animation-timeline`

Replaces IntersectionObserver for reveals, progress bars, and parallax, and runs off the main thread so it stays smooth under load.

```css
@supports (animation-timeline: view()) {
  .reveal {
    animation: rise linear both;
    animation-timeline: view();
    animation-range: entry 15% cover 35%;
  }
  @keyframes rise { from { opacity: 0; transform: translateY(24px); } to { opacity: 1; transform: none; } }
}

.progress { animation: grow linear both; animation-timeline: scroll(root block); transform-origin: left; }
```

**The `@supports` guard is mandatory, not optional.** Without it, browsers lacking support render `opacity: 0` permanently and the page is blank. Same reason `prefers-reduced-motion` must reset these to a visible end state rather than merely stopping them.

And per `ai-tells.md`: one authored moment. `.reveal` on every section is the single most recognizable AI-page signature there is.

## `popover` and anchor positioning

Tooltips, menus, and comboboxes without a positioning library, rendered in the top layer so they escape `overflow: hidden` and stacking contexts:

```html
<button popovertarget="menu" id="menu-btn">Actions</button>
<div popover id="menu">…</div>
```

```css
#menu { position-anchor: --menu-btn; position-area: block-end span-inline-start; }
#menu-btn { anchor-name: --menu-btn; }
#menu { position-try-fallbacks: flip-block, flip-inline; }
```

Light dismiss, top-layer stacking, and Escape handling come free. Anchor positioning has thinner support than the rest of this file — check the target browsers, and keep a static fallback position so an unsupported browser gets a menu in the wrong-ish place rather than a menu at 0,0.

`<dialog>` with `showModal()` covers real modals: focus trapping, inert background, Escape, and `::backdrop` all built in. Never hand-roll a modal.

## Small ones that remove real code

- **`field-sizing: content`** — textareas that grow with their content. Deletes the classic scrollHeight dance.
- **`text-wrap: balance`** on headings, **`pretty`** on paragraphs. Balance is capped at a few lines by design; do not put it on body copy.
- **`:user-invalid`** instead of `:invalid` — only styles a field the user has actually interacted with, so an empty form is not a wall of red on load.
- **`interpolate-size: allow-keywords`** plus `transition-behavior: allow-discrete` — animate to `height: auto`, and animate `display` changes. This is what accordions and disclosure panels always wanted.
- **`content-visibility: auto`** on long lists and below-the-fold sections, with `contain-intrinsic-size` to keep the scrollbar honest.
- **`<details>`/`<summary>`** with `name=` for a zero-JS accordion group where only one opens at a time.
- **`color-scheme`** on `:root` — themes form controls, scrollbars, and the caret to match. One line, easy to forget, visible immediately.

## What still needs JavaScript

Real state (data, routing, auth, optimistic updates), anything a test must assert, anything a screen reader must be told about (`aria-live`, focus management), and anything where the CSS version would be so clever that the next person cannot change it. Cleverness that survives one reading and not two is a cost, not a saving.
