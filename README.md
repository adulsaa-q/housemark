# Housemark

The mark a workshop stamps on its own work — as opposed to what came off a production line. A standing frontend standard for Claude Code: the **technical floor** (OKLCH theming, fluid type, Thai/Latin font pairing, tabular numerals, container queries, `:has()`, View Transitions, scroll-driven animation, live-region accessibility) plus a named list of the patterns that make a page read as AI-generated instead of built by a real product team.

It does not pick a visual direction — that's the brief's job, and, when it's installed, [impeccable](https://github.com/pbakaus/impeccable)'s job. This skill is the layer underneath: mechanics that hold across every brand and every direction, and a diagnostic for the "why does this look like AI made it" feeling that's otherwise hard to pin down and easy to re-explain in every prompt.

## Install

**Claude Code plugin marketplace (recommended):**

```
/plugin marketplace add adulsaa-q/housemark
/plugin install housemark
```

**Or symlink a clone directly:**

```bash
git clone https://github.com/adulsaa-q/housemark.git
cd housemark
./install.sh
```

Either way, restart Claude Code (or run `/doctor`) afterward so it picks up the skill.

## What's inside

| File | Covers |
|---|---|
| `skills/housemark/SKILL.md` | How this composes with `impeccable`, the floor, before-you-write-code checklist |
| `references/ai-tells.md` | The named list of AI-page tells — structure, surface, motion, copy — and why each one reads as machine-made |
| `references/tokens.md` | OKLCH color roles, light/dark derivation, Thai+Latin type pairing, spacing scale |
| `references/native-css.md` | `@container`, `:has()`, View Transitions, `animation-timeline: view()`, popover/anchor positioning |
| `references/operate.md` | Dashboards, queue displays, kiosks — viewing distance, `aria-live`, stale-data states, audio gating |
| `references/targets.md` | Delivery-target specifics: single HTML, React/Next, Claude Artifact |
| `assets/starter.html` | A deliberately plain single-file starting point — tokens and mechanics only, no visual personality |
| `assets/presets/innovex.md` | Innovex Holdings brand preset (palette, type pairing) |

## Why this exists

AI-built interfaces tend to converge on the same defaults — the 3-column icon-card grid, the gradient headline, the fade-up-on-every-section, the fabricated "99.9% uptime" stat. None of it is *wrong* on its own; the problem is that fifteen average decisions in a row produce a page that could belong to any product. `references/ai-tells.md` names these patterns and explains why each one is a tell, so the fix isn't a longer prompt every time — it's a standing reference the model checks against before writing markup.

## License

MIT
