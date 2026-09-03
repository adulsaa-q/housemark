# Delivery targets

The floor in `SKILL.md` holds everywhere. What changes per target is how tokens are declared, what is available at runtime, and what will silently fail.

Pick the target from how the work will actually be used, and say which one you picked before building — a single file and a Next.js app are different deliverables, and rebuilding across them is expensive.

| Situation | Target |
|---|---|
| Show a stakeholder something today, one screen, no build step | Single HTML + Tailwind CDN |
| It will grow, have routes, be maintained, be in git | React / Next + Tailwind |
| Q wants to open it on a phone or share a link from chat | Claude Artifact |
| Wall display, kiosk, live dashboard | Single HTML (see also `operate.md`) |

---

## Single HTML + Tailwind CDN

Everything in one file: fonts preconnected, `tailwind.config` inline, tokens in `<style>`, theme script blocking in `<head>`, markup, one script block at the end. `assets/starter.html` is exactly this shape.

- Load the theme script **before** the stylesheet and before Tailwind, or the page flashes.
- The CDN build compiles at runtime, so arbitrary values (`w-[37ch]`) work, but a class assembled in JS (`'text-' + color`) does not — nothing scans your strings. Use CSS custom properties for anything dynamic.
- Everything you write in `<style>` after Tailwind's injection wins on equal specificity, which is the simplest way to own component classes.
- Honest limits: no purge, no font subsetting, network-dependent, and the CDN build carries a console warning about production use. This is a prototype and demo format. Say so when handing it over.
- Self-contained matters here: a file emailed to someone must not depend on assets that only exist on your machine. Inline SVG icons; data-URI small images.

## React / Next + Tailwind

- Tokens live once in `app/globals.css` — the same `:root` / `.dark` blocks from `tokens.md` — and are exposed to Tailwind through `@theme` (v4) or `theme.extend.colors` (v3). Components consume semantic names only.
- Theme: `next-themes`, or the same inline script rendered before hydration. A theme toggle that reads `localStorage` during render is a hydration mismatch; read it in an effect, or suppress hydration warning on `<html>` and set the class in the pre-paint script.
- Server Components by default. `'use client'` only where there is genuine interactivity, and pushed as far down the tree as it will go.
- Prefer CSS for presentation state per `native-css.md` — it survives hydration, works before JS loads, and cannot desync.
- `next/font` for self-hosting, which removes the CDN round trip and the layout shift. Subset Latin plus `thai` when Thai copy is present.
- Real images through `next/image` with explicit dimensions. Layout shift is a craft failure, not just a metric.

## Claude Artifact

A sandboxed page on its own origin, with a strict CSP. Read the Artifact tool's own rules before publishing; the constraints that matter for design work:

- **Write page content only** — no `<!doctype>`, `<html>`, `<head>`, or `<body>` tags. `<title>` and `<style>` go at the top of the file.
- **Scripts** load only from `cdnjs.cloudflare.com`, `cdn.jsdelivr.net/npm/`, `cdn.tailwindcss.com`, and `code.jquery.com`, pinned to an exact version, UMD builds. **Stylesheets** only from `fonts.googleapis.com` (fonts themselves from `fonts.gstatic.com`). Everything else — images, fetch, other CDNs — is blocked with no visible error. Inline all other CSS; embed images as data URIs.
- **Theming is a three-state contract.** An explicit viewer choice stamps `data-theme="dark"` or `="light"` on the root; the default "system" setting stamps nothing and only `prefers-color-scheme` distinguishes. So: define the full light palette on bare `:root`; redefine dark tokens under `@media (prefers-color-scheme: dark)` guarded as `:root:not([data-theme="light"])`; redefine them again under `:root[data-theme="dark"]`. Never let a color's only definition sit inside a media or attribute block. Give `body` an explicit token background — a transparent body borrows the host's ground.
- **No own theme toggle needed** — the viewer's own control drives it. Building one fights the host.
- `localStorage` works but can throw (private windows, thumbnail capture). Wrap every access in try/catch and render correctly with no stored value.
- Downloads the page initiates are inert for viewers; never offer a file through a link.
- Wide content scrolls inside its own `overflow-x: auto` container; the body must never scroll sideways.
- Mermaid renders natively in `<pre class="mermaid">` — do not load a library for it.

Load the `artifact-design` skill before writing an Artifact; it calibrates how much design investment the request warrants, and it is a required step for that tool.

## Cross-target hygiene

Whatever the target:

- Test both themes, at 320px and at the real target width, with real copy — including Thai, which is wider than English at the same point size and is where overflow shows up first.
- Keyboard through the whole surface once. Every focus stop visible, order matching the visual order.
- Reduced motion on, and confirm the page is fully usable and fully visible.
- Throttle the network once if anything loads asynchronously, and look at what the user sees at second one.
