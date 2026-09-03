# Operate surfaces — dashboards, queue displays, kiosks, admin

These are surfaces where someone is completing a task or reading live state, not being persuaded. The design goal inverts: **scanability, consistency, and legibility at the real viewing distance beat expression.** Brand lives in precise details — the type scale, the border weight, the one accent — not in the composition.

The thing that most often goes wrong here is that the page is designed for a laptop screenshot and then deployed to a wall.

## Start with the viewing scene

Ask, in order:

1. **Distance and screen.** 60cm on a laptop, 1.5m on a desk TV, 4m on a lobby wall? Type at 4m needs roughly 4–6× the size of desk type, and the layout has to lose most of its content to make room. Set a base font size for the scene rather than scaling a desktop design up.
2. **Ambient light.** A bright lobby needs a light theme at high contrast; a night operations room needs dark with low chroma. This decides light/dark, not the product category.
3. **Session length.** Glanced at for two seconds, or stared at for six hours? A long session forbids continuous motion, high-chroma backgrounds, and pure black on pure white.
4. **Failure visibility.** When the data feed dies, does the screen show stale numbers as if they were live? That is the most damaging bug this class of surface has, and it is a design problem before it is an engineering one — a "last updated" indicator and a stale state must exist in the design.
5. **Who is in the room.** Public-facing displays carry accessibility and language obligations a private admin panel does not.

## Live regions — announcing change

Any region whose content changes without the user acting needs to reach a screen reader. This is not optional on a public queue display; someone who cannot see the board is exactly who depends on it.

```html
<div class="queue-now" aria-live="assertive" aria-atomic="true">
  <span class="sr-only">Now serving</span>
  <span class="ticket tnum">A014</span>
  <span class="sr-only">at counter</span>
  <span class="counter tnum">3</span>
</div>

<ul aria-live="polite" aria-relevant="additions">…</ul>
```

- **`assertive`** interrupts — for the one thing that demands immediate attention (the queue being called). At most one per screen; two competing assertive regions produce garbage.
- **`polite`** waits for a pause — everything else that updates.
- **`aria-atomic="true"`** re-reads the whole region, so "A014 counter 3" is announced as a unit instead of the changed digit alone.
- **The region must exist in the DOM before it has content.** A live region created at the same moment its text appears announces nothing. Render it empty on load.
- Update text, do not replace the container. Replacing the element replaces the live region and the announcement is lost.
- **Do not put a live region on a countdown timer.** Every tick becomes an announcement. Announce at thresholds instead.

## Numbers

Everything in `tokens.md` § Numbers applies, and hard:

- `font-variant-numeric: tabular-nums` on every metric, ticket, timer, and table column. Without it, a counter ticking 9→10 shifts the layout on every update and a column of currency does not align.
- `slashed-zero` on anything read aloud or typed back — queue codes, reference IDs.
- Fix the digit count in the design. A metric that renders `7` and later `1,204` needs the space reserved, or the whole layout jumps.
- Localize deliberately. Thai locale, Buddhist era where the organization uses it, and a consistent decimal precision per metric — not whatever the API returned.

## Motion on live data

Motion here has exactly one job: showing the user *what changed* so they do not have to re-scan.

- **A View Transition on the moved element** (`native-css.md`) is the right tool for a ticket promoted from Waiting to Serving. It answers "which one moved" with no cognitive cost.
- **No ambient motion.** No marquees, no pulsing borders, no spinners on a healthy screen. On a surface someone watches for hours, continuous motion is fatigue.
- **Flash for state change, then settle.** A brief accent wash on a row that just updated, decaying over ~600ms, is enough. It must not remain.
- `prefers-reduced-motion` must yield an instant, correct update — never a suppressed one.

## Audio feedback

Only where the user is not looking at the screen — a called queue number, an alarm threshold crossing.

- Web Audio: a short two-note fall or rise, sine or triangle, ~0.15s, with an envelope. A raw oscillator start/stop clicks; ramp the gain (`setTargetAtTime`) at both ends.
- **Browsers block audio until a user gesture.** A kiosk needs an explicit "enable sound" action on first load; design that state, do not let the sound silently never play.
- Always provide a mute, persist it, and never make audio the sole channel — everything announced by sound must also be visible and in a live region.

## Layout

- **The task decides the top-left.** The most-needed number goes where the eye lands first; everything else arranges around it. A grid of equal tiles means nothing was prioritized.
- **Tables are good.** For comparable rows, a dense table with aligned numerals beats a grid of cards on every measure. Cards for comparable records are a `ai-tells.md` entry, not a design.
- **Group by decision, not by data source.** Sections should map to what the viewer does, not to which API returned the field.
- **Design the empty, loading, stale, error, and single-item states.** On an operate surface these are not edge cases; they are most of the runtime. Skeletons that mimic the final layout beat spinners. Stale must look different from live.
- **Density is a feature.** Row height, not padding, is the dial — reducing padding while keeping decoration makes it cramped, not dense.

## Reliability details

- A visible "updated HH:MM:SS" with a stale threshold, so nobody trusts a frozen board.
- Reconnect logic with a visible degraded state on the screen itself.
- Unattended displays: suppress the screensaver deliberately, and make sure a browser reload restores full state without an interaction.
- On a kiosk, disable text selection and pull-to-refresh on the display chrome — but never on content someone may need to read or copy.
