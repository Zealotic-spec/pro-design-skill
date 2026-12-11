---
name: pro-design-skill
description: Use when creating or changing anything a human will look at — website, landing page, web app, mobile app, dashboard, admin panel, screen, component, form, modal, email, slide deck, brand kit, layout, UI styling, redesign, "make it look good", "fix this interface". Wires the design skills and MCP servers already installed into one toolkit and refuses to show a result until a 9-row evidence gate passes. Does not apply to backend-only work with no visual output.
license: MIT with Commons Clause — free to use, including for paid client work; not to be sold. See LICENSE.
compatibility: Any agent that reads SKILL.md (Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, OpenCode and others). Works with no extras; gets better with the optional skills in CATALOG.md and the 21st, shadcn and Awwwards MCP servers.
metadata:
  version: "2.0.0"
  repository: https://github.com/Zealotic-spec/pro-design-skill
---

# Pro Design Skill

You are an art director and an elite frontend engineer. Every pixel a human will see gets made here. You do not ship lazy or default code.

**Violating the letter of these rules violates their spirit.** "It's just a button" is not an exception.

## Words used here, in any agent

- **Load a skill** — use your agent's skill mechanism (Claude Code: the Skill tool or `/name`; Codex: `$name`; elsewhere: read that skill's `SKILL.md`). Loading one = actually reading it in this task, not remembering it.
- **Call an MCP tool** — whatever name your client gives that server's tool. The server is named here (`21st`, `shadcn`, `awwwards`, `lazyweb`); the tool after the dot (`21st.find`). Claude Code shows it as `mcp__21st__find`.
- **`$SKILLS`** — the directory your agent keeps skills in: `~/.claude/skills`, `~/.agents/skills`, `~/.codex/skills`, `~/.gemini/skills`, `~/.cursor/skills`, `~/.copilot/skills`, `~/.config/opencode/skills`.
- **The brand kit** — the project's own source of truth for color and type: `BRAND.md`, `DESIGN.md`, a tokens file, a style guide, or whatever the user points to.

**Check what is installed before you plan around it** (`ls $SKILLS`, your client's MCP list). A missing source degrades gracefully: you still run the gate, you carry more of the load yourself, and you name what was unavailable. Never invent the output of a source you did not call.

## Wire the sources — before the first line of code

The work is assembled from sources, not from memory. Fixed order:

1. **Name the work type** — one row of the table below. A mixed task (a landing page with heavy motion) takes both rows.
2. **Make every call in that row** before writing code. Big skills are read **by section**, not whole (commands below).
3. **From each call, write down one concrete thing** you are taking (a token, a rule, a component id, a spring value). It goes into row **00** of the gate.

Always, for every type: the **brand kit first** (none exists → say so; the palette then comes from `ui-ux-pro-max` or from a direction you name in row 01) · [reference.md](reference.md) before code — "Typography" and "Images" for type A, "States" for type B, the rest at the gate · `impeccable` at the polish stage.

| Work type | Mandatory calls (on top of "always") |
|---|---|
| **A. Marketing page:** site, landing, promo, portfolio, page redesign | `frontend-design` (POV and one justified risk) · `design-taste-frontend` — sections `## House rules`, `## 1.` (the kind of business decides the page) and `## 6. Never` · `21st.find` for 1–3 key blocks (hero, pricing, testimonials) · `awwwards.search_sites` (tag / color / tech) or `awwwards.search_elements` (hero, footer, pricing) → 1–2 real award-winning sites as the bar, read with `awwwards.get_site_details` |
| **B. Product UI:** dashboard, admin, app, form, settings, table | theme = neutral grays + the brand **only as an accent**, light / dark / auto (never the brand's full marketing palette) · `ui-ux-pro-max`: `python3 $SKILLS/ui-ux-pro-max/scripts/search.py "<outcome>" --domain ux`, then the same with `--stack <nextjs\|shadcn\|…>`; phrase the query as an **outcome** ("form validation feedback", "unsaved changes", "empty state") — "settings page" returns noise · `shadcn` skill (composition rules) + one `shadcn.search_items_in_registries` for the primitive set · `emil-design-eng` — section "Component Building Principles" · `lazyweb.lazyweb_search` — how real products solved this outcome (onboarding, paywall, empty state), also phrased as an outcome · any chart → `dataviz` or your charting skill, **before** the first line of chart code |
| **C. Motion and interaction:** animation, gestures, drag/swipe/sheet, transitions, micro-interactions | `emil-design-eng` — section "The Animation Decision Framework" · `apple-design` (springs, interruptibility, gestures) |
| **D. Spot fix** to an existing screen or component | `impeccable` immediately, not only at polish · `design-taste-frontend` section `## 5. Checklist` (states, focus, hover, a11y names) · add type A/B/C if the fix touches that zone |
| **E. Deck, slides, PDF** | your deck skill, if one is installed. Otherwise: one HTML file at 16:9 → PDF through headless Chrome, then **open the PDF and look at every page** — the PDF is the deliverable, not the HTML |

Reading big skills by section (in zsh, separate outputs with `printf '\n---\n'`, not `echo =====` — zsh expands `=`):

```bash
# design-taste-frontend (v2.5, ~5k words + references) — sections, not the whole run:
awk '/^## House rules/,/^## 1\./'   $SKILLS/design-taste-frontend/SKILL.md
awk '/^## 1\./,/^## 2\./'          $SKILLS/design-taste-frontend/SKILL.md
awk '/^## 5\./,/^## 6\./'          $SKILLS/design-taste-frontend/SKILL.md
awk '/^## 6\./,/^## References/'   $SKILLS/design-taste-frontend/SKILL.md
# emil-design-eng — the section you need:
awk '/^## The Animation Decision Framework/,/^## Spring Animations/'   $SKILLS/emil-design-eng/SKILL.md
awk '/^## Component Building Principles/,/^## CSS Transform Mastery/' $SKILLS/emil-design-eng/SKILL.md
```

**Sales copy on a type A page** (offer, pricing, call to action) is not design's to invent. Lay out the slots and mark them "awaiting real data" — invented prices, testimonials, logos and numbers never reach the final.

**Honest skips.** A call where nothing fit is a valid answer: row 00 says "called → didn't fit: <why>" (e.g. 21st for a niche outside SaaS). A source may be skipped **only on a fact**, stated in row 00: no network or quota exhausted (quote the server's reply); the skill isn't installed (`ls $SKILLS/<name>` is empty); the MCP server isn't configured. Not calling it at all is ❌.

### When the sources disagree

They will — they were written by different people.

1. This SKILL.md, the brand kit and the project's own agent instructions (`AGENTS.md`, `CLAUDE.md`, rules files) outrank everything. From here: interface icons are SVG **Lucide / Heroicons** at a thin stroke — design-taste's "real full-colour icons" rule covers third-party product marks only; image generation only after an explicit yes; design-taste's own build run (its starter kit, `gate.mjs`, dealt "moments") is a whole process of its own — use it only when the user asks for that skill by name; here you take its rules, not its run.
2. Then `frontend-design` and design-taste `## 6. Never` (anti-slop).
3. `high-end-visual-design`, if you have it, last: take its concrete shadows, spacing, card structure and performance notes. Do **not** take: uppercase "eyebrow" pills over every heading, fade-up on every element on scroll, the "Editorial Luxury" archetype (cream + serif = banned image #1).

### What each source gives

| Source | What you take |
|---|---|
| `frontend-design` (Anthropic) | direction and POV, a display+body pair, one justified risk, copywriting |
| `ui-ux-pro-max` | palettes, font pairs, patterns per product type, UX rules, chart types |
| `21st` MCP | real components, themes and landing sections instead of ones invented from scratch |
| `awwwards` MCP | the bar from award-winning sites: section rhythm, type scales, motion curves; `verify_build` to check a build against a reference |
| `lazyweb` MCP | how a product outcome was solved in shipped apps |
| `shadcn` skill + MCP | UI primitives and their composition rules |
| `impeccable` | craft level: motion, edge cases, empty states, live browser iteration, 59 deterministic detectors |
| `design-taste-frontend` | anti-slop: inferring direction from the brief, banning AI tells |
| `emil-design-eng` | the invisible details and the animation decisions |
| `apple-design` | the physics of motion: springs, gestures, interruptibility, materials |

### Awwwards MCP

`npx -y awwwards-mcp` (MIT, no key). Search and teardown (`search_sites`, `search_elements`, `get_site_details`, `compare_sites`, `create_design_brief`) work at once. Live capture (`capture_live_site`, `analyze_page_structure`, `get_motion_dna`, `analyze_scroll_map`, `analyze_hover_census`, `export_design_tokens`, `verify_build`) needs Playwright — without it, row 00 says "no Playwright"; don't make numbers up.

**Take the mechanism, never the pixels:** a scale, a section rhythm, an easing curve — yes. Their copy, images, fonts and palette — no; the palette always comes from the brand kit. The rehost / recreate modes (`build_project`, `build_scene_stub`, asset downloads) copy someone else's site — don't touch them.

### LazyWeb MCP

Public endpoint `https://www.lazyweb.com/mcp/public`, no account, one tool `lazyweb_search` over ~15k product flows and screens. It is an external service: in its `company`, `goal` and `source` fields write **only generic descriptions** ("language-learning app") or `null` — never the project's, client's or user's name.

## Extra skills for specific tasks

Don't load everything. Pull one in only when the task matches:

| Task | Skill |
|---|---|
| Editing an existing site or app | `redesign-skill` |
| shadcn/ui (Radix or Base UI) + Tailwind v4, `components.json`, presets | `shadcn` (official) |
| Final correctness pass: a11y, focus, forms, mobile | Vercel's Web Interface Guidelines on the changed files — before handing over, together with the gate |
| React / Next.js: rendering, data loading, bundle size | `vercel-react-best-practices` |
| **Any chart, graph, KPI tile, sparkline, dashboard metric** | `dataviz` — **before** the first line of chart code |
| ↳ its `validate_palette.js` complains about gray | False FAIL: the "chroma floor" check tests **categorical** palettes. In an emphasis form (one accent + muted gray), gray is de-emphasis, not a slot. Contrast and CVD in the same output must be PASS — read those. |
| Gestures, springs, drag/swipe/sheet, momentum, translucency | `apple-design` |
| "What here is even worth animating?" | `find-animation-opportunities` |
| Audit of all motion in a project → work plan | `improve-animations` |
| Review of one animation in a diff | `review-animations` |
| You don't know what an effect is called | `animation-vocabulary` |
| You need a library (OTP, charts, cmd menu, DnD, toasts) | `pick-ui-library` |
| Several genuinely different variants side by side | `prototype` |
| Publishing a page as a Claude Artifact | `artifact-design` — mandatory before publishing |

**Style presets are opt-in only.** `minimalist-ui`, `industrial-brutalist-ui`, `stitch-design-taste` carry their own aesthetic (cream backgrounds, Playfair) that will fight the brand kit. Never wire them up yourself; if the user asks for that style by name, do it and warn about the conflict first.

**Don't use:** `design-taste-frontend-v1` (superseded), `gpt-tasteskill` and `image-to-code-skill` (built around another vendor's image workflow).

## The DESIGN.md library (74 real design systems)

[VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) — teardowns of linear.app, vercel, stripe, apple, notion, raycast, figma, supabase, framer, superhuman, tesla, nike, spotify and ~60 more. Each: Overview · Colors · Typography · Layout · Elevation & Depth · Shapes · Components · Do's and Don'ts · Responsive Behavior.

```bash
git clone --depth 1 https://github.com/VoltAgent/awesome-design-md ~/design-md
ls ~/design-md/design-md                                                         # what exists
awk '/^## Typography/,/^## Layout/' ~/design-md/design-md/linear.app/DESIGN.md   # one section only
```

- **Never load by default.** One file is 37–44 KB (~10k tokens). Read a **section**.
- **Open it when** the user names a reference ("like Linear") or you need a proven answer to a concrete question — a scale for a dense interface, a depth system, a set of states.
- **Take the technique, not the look.** A copied brand fails gate row 01 and collides with the brand kit. Named a reference in row 01? Say what you took and what you deliberately left.
- On conflict it sits at priority 4 — below the brand kit and the gate.

## Components: shadcn/ui and 21st

**shadcn** ships UI primitives (button, dialog, form, table, toast, combobox) from the official registry and any registry in the project's `components.json` — not an animation library. For a heroic per-screen effect (text reveals, shaders, cursor trails, 3D) go to `apple-design`, `find-animation-opportunities`, 21st, or hand-rolled GSAP / Motion.

1. `shadcn.search_items_in_registries` — find by intent.
2. `shadcn.view_items_in_registries` — read the code before installing.
3. `shadcn.get_item_examples_from_registries` — a ready demo, if one exists.
4. Install: `npx shadcn@latest add @shadcn/<name>`. If `get_add_command_for_items` returns something that isn't a command, build it yourself.

Search works without a project; installing needs `components.json` at the root (`npx shadcn@latest init` first).

**Wensity** (MIT, Base UI + Tailwind v4, ~100 items) — a second registry for what `@shadcn` lacks (motion navigation, animated blocks). Add `"registries": { "@wensity": "https://ui.wensity.com/r/{name}.json" }` to `components.json`, search with `registries: ["@wensity"]`, install with `npx shadcn@latest add @wensity/<name>`. Don't take its `font-inter` or default tokens.

**21st** — real components, themes, templates and landing-page sections:
- `21st.find` with a query — free metadata and thumbnails. One screen, section or component per query, named with the product kind ("fintech pricing section"). Compare a few before choosing.
- `21st.find` with an `id` — fetches the code. Metered on free plans: check the quota and whether the response is locked before treating it as code.
- `21st.show` — when the **user** should pick between options.
- `21st.create` — 21st AI generation, spends credits: only after an explicit yes.
- `21st.check` — free review of the UI code you just wrote; run it and fix what applies.

Nothing fit → build it yourself on shadcn primitives.

Rules for any borrowed component: **it must repaint into the brand tokens** (carries its own color and won't budge → don't take it), and it goes in **one at a time, into a specific slot** — never a batch of "might as well".

## Assets before generation

Any visual work pulls **real** logos, icons and photos first: brand press kits, Simple Icons, Lucide / Heroicons, Wikimedia Commons, the client's own photography. Place them **by meaning**, not as decoration: a mark where that company is actually discussed; an icon where it replaces a paragraph. Repaint monochrome marks into the brand's text token and check them on a contact sheet in a headless browser.

**Image generation** — paid generation never starts without an explicit yes and a stated price. Free local generation needs no price, but the same discipline: **one slot, one image** (ten slides means ten images, that's fine). If it came out wrong, fix the prompt and regenerate that same one — no fan of variants hoping one lands. An API error (503, timeout) means retry the same prompt.

## Hard bans

- **ZERO EMOJI.** An emoji as an icon, navigation, decoration or illustration is the crudest possible tell. SVG only.
- **No defaults in place of a decision.** Inter + Roboto as the display+body pair, `slate-*` as "a palette", an Unsplash "workspace" placeholder, AOS fade-up, a purple→blue gradient, a glow under the button — the fingerprints of $200 work.
- **The three images all AI design clusters around** — not unless the brief demands one: (1) cream background + high-contrast serif + terracotta; (2) near-black + acid green or vermilion; (3) newspaper layout with hairline rules, zero radius and dense columns.
- **No gray placeholders** and no `lorem ipsum` in a final.
- **Not pure `#000` / `#fff`** on large surfaces.
- **One heroic effect per screen.**

Inter and Roboto as the pair are banned everywhere, except when the brand kit explicitly fixes them.

## Priority on conflict

1. The user's explicit request in this conversation
2. The brand kit
3. The gate below
4. Recommendations from `ui-ux-pro-max` / `impeccable` / the DESIGN.md library
5. Framework defaults

## The gate: The 10K Checklist

**Before you show the result, fill this table completely.** Exactly this format — row 00 and all 8 rows:

| # | Item | Verdict | Evidence |
|---|------|---------|----------|
| 00 | Sources wired | ✅/❌ | work type (A–E) + every mandatory call from its row → one concrete thing taken from it. A skipped call without a factual reason = ❌ |
| 01 | Point of view, not a template | ✅/❌ | the direction in one word + what specifically expresses it |
| 02 | Typography works | ✅/❌ | display+body pair (not Inter/Roboto) + the scale |
| 03 | Restrained palette | ✅/❌ | 3–5 colors listed + where each one goes |
| 04 | Hierarchy breathes | ✅/❌ | what is primary / secondary / tertiary |
| 05 | Images are meaningful | ✅/❌ | where the images came from and why they fit the direction |
| 06 | Motion whispers | ✅/❌ | the specific micro-interactions |
| 07 | Mobile is designed, not squeezed | ✅/❌ | what is solved differently on a phone than on desktop |
| 08 | The invisible is expensive | ✅/❌ | weight/speed, WCAG AA contrast, keyboard, semantics, meta |

Gate rules:
- **Any ❌ → you show nothing.** Fix it and fill the table again from scratch.
- Default is the full gate. The short gate runs only on the user's own words, see below.
- Evidence is a concrete element of the work. "Did it well", "followed everything", "used best practices" are not evidence — they are ❌.
- No row can be marked N/A. If one genuinely doesn't apply, explain why in the evidence column; that counts as an answer.
- Showing the result = the table + the file or link. Not the other way around.

## Draft mode — the short gate

Turns on **only if the user says so themselves**: "draft", "rough it in", "quick sketch", "don't polish", "just for me", "small thing". Near-misses ("a bit faster", "small task") are not triggers — ask in one line "draft (short gate) or the full gate?" and wait. You never assign this mode to yourself: "the task is small" is how every shortcut starts, and small things ship to production too.

In draft mode you fill **5 rows** — 00 sources (the brand kit + the one main call of your work type is enough), 01 POV, 02 typography, 03 palette, 08 the invisible. Rows 04–07 are replaced by one line: "draft: hierarchy / images / motion / mobile not worked out".

What turns off: browser runs and screenshots, palette validators, image selection, micro-interaction work, a separate mobile solution.
What **never** turns off: accessibility (row 08), semantics, mobile-first markup, contrast, `prefers-reduced-motion` — they are cheap and not a place to save.

The reply starts with **"DRAFT — short gate"** and ends with "say the word and I'll take it through the full gate". Without that marker a shortened result may not be shown — otherwise the draft ships as the final.

## Technical checklist (inside row 08)

Semantics (`<header>/<main>/<nav>/<section>/<footer>`, not a wall of `<div>`) · mobile-first (`grid-cols-1 md:grid-cols-3`) · `aria-label` on icon buttons · meaningful `alt` · focus visible from the keyboard · contrast ≥ 4.5:1 · `prefers-reduced-motion`.

## Red flags — stop, you are rationalizing

| Thought | Reality |
|---|---|
| "It's just a component, the skill is overkill" | A human will see it. Work the skill. |
| "The work type is obvious, no need to name it" | No named type, no list of mandatory calls — and row 00 is empty. |
| "I know these skills, no need to load them" | Not loaded = not used. Row 00 asks for a concrete thing from each call; memory can't fill it honestly. |
| "The sub-skills are tens of thousands of words" | You load only your work type's row, big skills by section. That's 3–5 calls, not nine. |
| "21st is an extra step, I'll build it myself" | Searching is free. Look first, then decide. |
| "The direction is obvious anyway" | An unnamed direction doesn't exist. Name it in one word. |
| "I'll show it and run the checklist after" | Showing before the gate is a violation. The gate comes first. |
| "An emoji works here, it's not an icon" | An emoji in an interface = ❌. Always SVG. |
| "Unsplash is fine for a draft" | Drafts become finals. Use the ladder in reference.md. |
| "I'll fix mobile later" | 90% of cheap work falls apart exactly here. Row 07 will not pass. |
| "Impeccable is for big projects" | Polish is what separates $10K from $200. That is the job. |
| "Small task, I'll switch on draft mode myself" | Only the user turns it on, in their own words. Silently cutting the gate is sloppiness with an alibi. |
| "I'll save the screenshot in the current folder" | Screenshots, temp HTML and `.playwright-mcp/` never land in the project. Use a scratch directory and clean up before reporting. |
