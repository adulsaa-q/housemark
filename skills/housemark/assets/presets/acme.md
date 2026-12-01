# Preset — Acme

Load only when the work is for Acme. Acme is a fictional brand, included so this repo has an example of the preset shape. A preset supplies palette, typography, and hard brand constraints. It never supplies layout, section structure, or components — those are decided per surface.

Copy this file and replace every value before using it for real work. Do not put a real client or employer name in a public copy of this repo.

## Palette

Pine as the primary, a single berry accent. The berry is scarce: one place per screen at full strength, typically the primary action. Used as decoration it stops meaning anything.

These hues are invented for the example. They are not a stand-in for any real identity.

```css
:root {
  --surface:        oklch(0.99 0.008 150);
  --surface-alt:    oklch(0.96 0.010 150);
  --surface-raised: oklch(1.00 0     0  );

  --content:        oklch(0.22 0.020 155);
  --content-muted:  oklch(0.44 0.018 155);
  --content-faint:  oklch(0.62 0.012 155);

  --border:         oklch(0.90 0.010 150);
  --border-strong:  oklch(0.78 0.014 150);

  --brand:          oklch(0.42 0.090 155);  /* pine — structure, links, charts */
  --accent:         oklch(0.55 0.160 350);  /* berry — action and active state only */
  --accent-hover:   oklch(0.48 0.160 350);
  --accent-contrast:oklch(0.99 0     0  );
  --accent-wash:    oklch(0.55 0.160 350 / 0.10);
}

:root.dark {
  --surface:        oklch(0.16 0.015 155);
  --surface-alt:    oklch(0.20 0.016 155);
  --surface-raised: oklch(0.24 0.016 155);

  --content:        oklch(0.97 0.008 150);
  --content-muted:  oklch(0.78 0.012 150);
  --content-faint:  oklch(0.64 0.010 150);

  --border:         oklch(0.30 0.014 155);
  --border-strong:  oklch(0.42 0.016 155);

  --brand:          oklch(0.74 0.080 155);
  --accent:         oklch(0.74 0.120 350);
  --accent-hover:   oklch(0.80 0.110 350);
  --accent-contrast:oklch(0.16 0.015 155);
  --accent-wash:    oklch(0.74 0.120 350 / 0.14);
}
```

The accent lightens in dark mode so it still clears contrast on a dark surface. Role names match `references/tokens.md`; only the hues are brand-specific.

## Typography

Geist for Latin, Anuphan for Thai — Latin first in the stack so the Thai face is only used for Thai codepoints. Weights 400/500/600. This is one of the public pairings already listed in `references/tokens.md`; a real preset would name the faces the brief actually requires.

## Constraints

- The wordmark is the word "Acme" set in the text face. This example has no logo file.
- Metrics and table columns use tabular numerals.
- One accent hue. Do not add a second hue, a gradient headline, or a drop-shadow stack.
- Thai and English copy both need to fit; design to whichever string is longer.
