# Preset — Innovex Holdings

Load only when the work is for Innovex. A preset supplies palette, typography, and hard brand constraints. It never supplies layout, section structure, or components — those are decided per surface.

## Palette

Deep corporate blue as the primary, warm orange as the scarce accent. The orange is *scarce*: one place per screen at full strength, typically the primary action or the currently-active record. Used as a section decoration it stops meaning anything.

```css
:root {
  --surface:        oklch(0.99 0.010 240);
  --surface-alt:    oklch(0.96 0.010 240);
  --surface-raised: oklch(1.00 0     0  );

  --content:        oklch(0.20 0.020 240);
  --content-muted:  oklch(0.44 0.020 240);
  --content-faint:  oklch(0.62 0.015 240);

  --border:         oklch(0.90 0.010 240);
  --border-strong:  oklch(0.78 0.012 240);

  --brand:          oklch(0.45 0.140 260);  /* deep corporate blue — structure, links, charts */
  --accent:         oklch(0.60 0.150 45);   /* alert orange — action and active state only */
  --accent-hover:   oklch(0.54 0.150 45);
  --accent-contrast:oklch(0.99 0     0  );
  --accent-wash:    oklch(0.60 0.150 45 / 0.10);
}

:root.dark {
  --surface:        oklch(0.13 0.020 240);
  --surface-alt:    oklch(0.17 0.018 240);
  --surface-raised: oklch(0.20 0.018 240);

  --content:        oklch(0.97 0.008 240);
  --content-muted:  oklch(0.76 0.010 240);
  --content-faint:  oklch(0.60 0.010 240);

  --border:         oklch(0.25 0.014 240);
  --border-strong:  oklch(0.40 0.016 240);

  --brand:          oklch(0.68 0.120 260);
  --accent:         oklch(0.70 0.130 45);
  --accent-hover:   oklch(0.76 0.130 45);
  --accent-contrast:oklch(0.13 0.020 240);
  --accent-wash:    oklch(0.70 0.130 45 / 0.14);
}
```

Note the accent lightens in dark mode. The light-mode orange on a dark surface fails contrast for text and reads muddy for fills.

## Typography

Inter for Latin, IBM Plex Sans Thai for Thai — Latin first in the stack so the Thai face is only used for Thai codepoints. Weights 300/400/500/600; 700 only for a display line. See `references/tokens.md` § Thai + Latin for leading and the tracking rule.

## Constraints

- Depth comes from 1px borders, not shadow stacks. This is a house habit worth keeping: it holds the enterprise register and it survives a wall display where soft shadows disappear entirely.
- Metrics, queue numbers, and table columns always tabular-nums.
- Thai and English copy both need to fit; design to whichever is longer per string, usually Thai.

## What the old master prompt got wrong

The earlier `2026_frontend_architect` prompt pinned several patterns as mandatory that are, in fact, the most-generated patterns on the web: numbered section labels (`04. CSS Native`), uppercase eyebrows above headings, a spotlight glow on every card, glass-and-blur as page decoration, the conic-gradient "glowing tier" card, and a fade-up reveal on every section. They were collected as marks of premium work; they now read as marks of machine work.

They are not banned — a brief can earn any of them. But they are defaults now, so reaching for one means the decision has not been made yet. See `references/ai-tells.md`.

What was genuinely right in that prompt, and is now in the technical floor: OKLCH theming, tabular numerals, `clamp()` type, container queries, `:has()`, View Transitions, scroll-driven animation, `aria-live` on called queues, font smoothing, and base-4 spacing.

## Archive

The original prompt and its two HTML references are preserved at
`/Users/q/PSN-Q/_knowledge/2026_frontend_architect/` — `Q_Master_UI_Library.html` (pattern catalogue) and `innovex_2026_mega_template.html` (full showcase page). Read them for the component implementations, not as a layout template to reproduce.
