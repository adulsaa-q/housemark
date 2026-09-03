# The tells — why AI-built pages look AI-built

A page reads as machine-made not because it is ugly, but because **every decision in it is the most probable decision.** Fifteen defaults in a row, each individually defensible, add up to a page that could belong to any product. Real design teams make a handful of specific, slightly costly choices, and those choices are what the eye registers as "someone made this".

So this is not a ban list. Each entry below is a place where the obvious answer is also the average answer. When you notice yourself reaching for one, that is the signal that the axis is still free — and that spending a decision there is what will make the page yours.

Read this before writing markup, not after. Auditing at the end produces a page with the tells removed; deciding up front produces a page that never had them.

---

## Structure

**Every section is a 3-column grid of equal cards.** Icon, heading, two lines of text, ×3, ×6, all the way down. Cards are the container you pick when you have not decided what the content actually is. Real pages vary: a comparison table where a table is right, a full-bleed image where the image carries the argument, a dense list where density is the point, one asymmetric split where one item genuinely matters more. Nested cards are always wrong.

**Everything is centered.** Centered label, centered heading, centered subhead, centered grid, repeated for six sections. Centered composition has no tension and gives the eye no edge to track down the page. Left-aligned text with an asymmetric grid is harder to get right and reads as authored.

**Perfectly even vertical rhythm.** Every section at the same padding, so nothing is emphasized. Editorial pages compress and expand: a dense stretch, then air. The rhythm *is* the hierarchy.

**Three of everything.** Three features, three tiers, three steps, three testimonials. Real content is uneven — four features and one of them matters most. Let the count come from the content.

**One container width, forever.** `max-w-7xl` on every section with nothing ever breaking out. One deliberate full-bleed or one narrower reading column tells the reader the page was composed.

**Section counters (01 / 02 / 03).** Numbering implies sequence. If the reader does not need the order, the number is decoration.

**An eyebrow / kicker above every heading.** A small uppercase tracked-out label saying roughly what the heading says. It exists to make the heading look "designed" and does the opposite. Delete it; the heading carries its own weight.

## Surface

**Gradient text on the headline.** Especially violet-to-blue. It was distinctive in 2021 and is now the single fastest way to date a page. Emphasis comes from weight, size, and space.

**Glass and blur as decoration.** `backdrop-blur` is a specific effect for a specific situation — content passing behind a floating surface. Applied to a static card on a flat background it blurs nothing and just costs paint.

**One uniform border-radius and one uniform shadow on everything.** No hierarchy in either. And a zero-offset colored halo is not a shadow; real depth has an offset and a soft blur, or the world commits to no shadows at all and uses crisp 1px borders instead.

**A tinted rounded square with an icon at the top of every card.** The single most-generated component on the internet.

**Emoji standing in for icons.** They render differently per platform, carry no consistent stroke weight, and are the clearest signal that no icon decision was made. Use a real icon library or authored SVG at one consistent weight.

**Monospace as a costume for "technical".** Mono is for code, data, and measurement. On body copy and labels it is a texture pretending to be a reason.

**Sparklines, progress rings, and soft-shadowed rounded rectangles standing in for content.** Decoration in the shape of information is worse than empty space, because it invites the reader to look and gives them nothing.

**Light or dark picked by category** — dark because "it's a dev tool", light because "it's enterprise". Pick it from the use scene: who, where, and under what ambient light. A wall display in a bright lobby is not a dark UI.

## Motion

**One identical entrance on every section.** Fade-up-on-scroll everywhere reads as a page-wide loading artifact, not as motion design. Choose one moment that deserves motion and let everything else simply be there.

**Content that starts invisible.** `opacity: 0` waiting on an observer means any failure — no JS, a slow parse, reduced motion handled badly — ships a blank page. Animate from an already-visible default, or guard with `@supports`.

**Linear or ease-in-out on everything.** Interface motion decelerates: fast out of the gate, settling at the end. Exponential ease-out on entrances and state changes.

**Motion that never rests.** Continuous marquees, endless pulses, spinning conic borders. Ambient movement competes with content forever, and on an operate surface it actively degrades the task.

## Copy

**Copy that fits any product.** "Seamlessly integrate", "Empower your team", "Everything you need to", "Built for the modern X". Words that survive being pasted onto a competitor's page are words that say nothing. Use the product's own vocabulary and concrete nouns.

**Invented metrics.** 99.9% uptime, 10,000+ users, 4.9/5 stars, three logos labeled "Trusted by". If the number is not real, do not fabricate one — ask, or design the section without it. This one is not just a style tell; shipping fake proof is a real problem.

**Controls named for the widget instead of the action.** "Submit", "OK", "Click here". A button says what it does: "Send invite", "Call next queue".

**Errors that name the error.** "Something went wrong" tells the user nothing. Name the problem and the recovery.

## What the tech-company register actually is

When a page is described as looking like Linear, Stripe, or Vercel, the quality being pointed at is almost never a specific visual trick. It is:

- **Density with control.** More real information per screen than a template would carry, held readable by disciplined spacing and type scale rather than by removing content.
- **A scarce accent.** One hue, appearing in one or two places per screen, mostly at low saturation, at full strength only where action lives. Most of the surface is neutral.
- **1px and optical alignment.** Crisp hairline borders instead of shadow stacks, and edges lined up optically rather than by the box model — icon centered to the cap height of its label, not to the line box.
- **Real product surface as the imagery.** An actual screenshot, an actual data table, an actual terminal. Not an abstract 3D blob.
- **Dark mode that was designed.** Not an inversion. Dark surfaces need lower chroma, shifted borders, and their own contrast pass; a light palette flipped algorithmically always looks slightly wrong and usually fails contrast somewhere.
- **Restraint as the loudest signal.** The things such a page conspicuously does not do — no gradient headline, no card grid, no stock illustration — are what makes it read as confident.

## The self-check

Before shipping, ask three questions honestly:

1. **Could this page be repurposed for a different product by swapping the words?** If yes, the design carries no argument.
2. **What is the one thing here I decided rather than defaulted to?** If nothing comes to mind, go back to `SKILL.md` § "Before writing code".
3. **What did I refuse?** A page with nothing refused is a page with nothing chosen.
