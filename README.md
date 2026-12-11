# pro-design-skill

**A design skill for any AI agent that refuses to show you its work until it's good.**

One folder with a `SKILL.md` — the open format that Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, OpenCode and a growing list of agents read the same way. Drop it in, and every interface your agent builds goes through the same process.

Every other design skill hands the model one point of view and hopes. This one adds what they don't:

1. **A gate.** Nine rows, each demanding a concrete piece of evidence. One ❌ and the model shows you nothing — it goes back and fixes it first. "I used best practices" is not evidence and scores a ❌.
2. **A conductor.** It doesn't replace the good design skills that already exist. It calls them — Emil Kowalski's craft skills, Impeccable's 59 detector rules, `ui-ux-pro-max`'s 192 palettes, 21st.dev's real components, award-winning sites from Awwwards — and makes them work as one toolkit instead of eight competing opinions.
3. **A route per job.** A landing page, a dashboard, an animation, a spot fix and a slide deck each get their own list of mandatory sources. The model names the job first, so it can't skip the parts it finds boring.

The taste is borrowed on purpose, from people who are better at their one thing than any single skill could be at all of them. The gate is the part that's original here.

---

## Install

**Any agent, one command** (both read the `skills/*/SKILL.md` layout of this repo):

```bash
npx skills add Zealotic-spec/pro-design-skill
```

```bash
gh skill install Zealotic-spec/pro-design-skill
```

**Or with the installer**, which can also fetch the third-party skills it conducts:

```bash
git clone https://github.com/Zealotic-spec/pro-design-skill
cd pro-design-skill
./install.sh                          # Claude Code if you have it, else the shared ~/.agents/skills
./install.sh --agent all              # Claude Code + the shared path every other agent reads
./install.sh --agent antigravity      # or: claude | agents | codex | gemini | cursor | copilot | opencode
./install.sh --with-catalog           # + 13 third-party design skills, fetched from their own repos
./install.sh --list                   # see exactly what that would fetch, install nothing
```

| Agent | Where the skill goes | How you call it |
|---|---|---|
| Claude Code | `~/.claude/skills/` | `/pro-design-skill`, or it triggers on its own |
| Codex | `~/.agents/skills/` or `~/.codex/skills/` | `$pro-design-skill` |
| Cursor | `~/.agents/skills/` or `~/.cursor/skills/` | `/` menu in Agent chat |
| Gemini CLI | `~/.agents/skills/` or `~/.gemini/skills/` | activated by the model |
| Google Antigravity (app, IDE, CLI) | `~/.gemini/config/skills/` | activated by the model |
| GitHub Copilot / VS Code | `~/.agents/skills/` or `~/.copilot/skills/` | `/` menu in chat |
| OpenCode | `~/.agents/skills/` or `~/.config/opencode/skills/` | automatic |
| Anything else | `./install.sh --dir <path>` | — |

**A chat app that installs skills by upload** (for example the Claude apps): build the archive and upload it in the app's skills settings.

```bash
./install.sh --zip        # → pro-design-skill.zip
```

**Anything without skill support** (ChatGPT project or custom GPT instructions, a rules file, `AGENTS.md`, a system prompt): print the whole thing as one markdown file and paste it in.

```bash
./install.sh --print > PRO_DESIGN.md
```

In a chat app with no terminal and no MCP servers, the skill can't fetch components or read other skills. It still runs the routes it can, says which sources were unavailable, and holds the full gate.

Nothing is ever deleted. An already-installed skill is skipped unless you pass `--force`.

## The gate

Before the model shows you anything, it fills this table. Completely.

| # | Item | Evidence it has to produce |
|---|------|----------------------------|
| 00 | Sources wired | the job type + one concrete thing taken from every mandatory source |
| 01 | Point of view, not a template | the direction in one word + what expresses it |
| 02 | Typography works | the display+body pair (not Inter/Roboto) + the scale |
| 03 | Restrained palette | 3–5 colors listed + where each one goes |
| 04 | Hierarchy breathes | what is primary / secondary / tertiary |
| 05 | Images are meaningful | where they came from and why they fit |
| 06 | Motion whispers | the specific micro-interactions |
| 07 | Mobile is designed, not squeezed | what is solved differently than on desktop |
| 08 | The invisible is expensive | weight/speed, WCAG AA contrast, keyboard, semantics, meta |

No row can be marked N/A. Showing you the result *is* the table plus the file — not the other way around.

There's a draft mode with a short gate (rows 00–03 and 08) for when you genuinely want something rough. It only turns on if **you** say "draft" or "rough it in" — the model can't award itself the shortcut, because "this task is small" is how every shortcut starts. Accessibility and mobile-first markup never turn off, in any mode.

## The routes

| Job | Mandatory sources, on top of the brand kit and `reference.md` |
|---|---|
| **A.** Marketing page | `frontend-design` · `design-taste-frontend` (by section) · 21st components · 1–2 award-winning sites from Awwwards as the bar |
| **B.** Product UI | neutral theme with the brand as accent · `ui-ux-pro-max` searched by outcome · `shadcn` · `emil-design-eng` · how shipped apps solved it (LazyWeb) · `dataviz` for charts |
| **C.** Motion | `emil-design-eng` · `apple-design` |
| **D.** Spot fix | `impeccable` immediately · interactive-state rules |
| **E.** Deck / PDF | your deck skill, or HTML → PDF and a page-by-page check of the PDF |

A missing source degrades gracefully: the model says what wasn't available and carries more of the load itself. It never invents what a source would have said.

## What passing looks like

The shape of the last thing you see before the file — here, for a pricing page:

| # | Item | Verdict | Evidence |
|---|------|---------|----------|
| 00 | Sources wired | ✅ | Type A. `frontend-design` → risk: tiers as a spec sheet · design-taste §6 → no fade-in on every section · 21st → pricing toggle structure, restyled · Awwwards → 1.25 type scale from a winning fintech site |
| 01 | Point of view, not a template | ✅ | *Instrument.* Reads like a spec sheet, not a sales page — no badges, every figure monospaced |
| 02 | Typography works | ✅ | Bricolage Grotesque 600 / Instrument Sans 400, five steps at 1.25, JetBrains Mono on the numbers |
| 03 | Restrained palette | ✅ | `#0D0F14` ground, `#151922` cards, `#E6E9EE` text, `#98A0AE` secondary, `#FF4A17` on the recommended tier and nowhere else |
| 04 | Hierarchy breathes | ✅ | Recommended tier at 1.15× scale, two others equal weight, FAQ tertiary at 15px |
| 05 | Images are meaningful | ✅ | No photography — each tier gets a line diagram of what it actually connects to |
| 06 | Motion whispers | ✅ | 2px card lift over 200ms, digits cross-fade on the monthly/annual toggle, 60ms stagger on first paint |
| 07 | Mobile is designed, not squeezed | ✅ | At 375px the tiers become a scroll-snap carousel with the recommended one pre-centered, CTA sticky above the safe area |
| 08 | The invisible is expensive | ✅ | 41 KB CSS, no framework, interactive at 0.9s, 7.2:1 body / 4.8:1 accent, full keyboard path, sectioned semantics |

One ❌ in that column and you would be seeing none of it — just the model going back to work.

## What's inside

```
skills/pro-design-skill/
├── SKILL.md          the gate, the routes, the orchestration, the hard bans
└── reference.md      build specifics: type, icons, images, depth, states, mobile, speed
```

Plus [**CATALOG.md**](CATALOG.md) — the design skills and MCP servers worth having next to it, with their sources and licenses.

## The hard bans

Things the model is not allowed to do, ever, without you explicitly asking:

- **Zero emoji.** An emoji as an icon, navigation or decoration is the crudest possible tell. SVG only.
- **No Inter + Roboto** as the display+body pair, no `slate-*` as "a palette", no AOS fade-up, no purple→blue gradient, no glow under the button. These are the fingerprints of $200 work.
- **Not the three images all AI design collapses into:** cream + contrast serif + terracotta; near-black + acid green; newspaper grid with hairline rules. Unless the brief actually asks for one.
- **No invented content.** No gray placeholders, no lorem ipsum, no made-up prices, testimonials or numbers in a final.
- **One heroic effect per screen.** Two animated backgrounds and shimmering text on top is slop, not craft.
- **Borrow mechanisms, not looks.** A type scale or a motion curve from a reference site — yes. Its palette, fonts, copy or images — never.

## Why this repo exists

Good design skills are scattered across GitHub and most people never find them. Some of the best ones circulate as anonymous copies with the author's name stripped off.

So this repo does three jobs: ship the gate, point at the good stuff, and keep pointing at it as better stuff appears. **It will keep being updated.** When a design skill lands that beats something in the catalog, it goes in and the weaker one comes out. Watch the repo, or check [CATALOG.md](CATALOG.md) — that's the file that moves.

## Attribution

Nothing here is a copy of someone else's skill. The catalog links to sources and `install.sh` fetches from them, so authors keep their stars, their license and their name.

Some excellent skills circulate with no author, no license and no canonical repo. They're listed under [Unattributed](CATALOG.md#unattributed) and deliberately *not* fetched. **If one of them is yours, open an issue** — it moves up into a proper section with your name on it.

## Contributing

Found a design skill that beats something in the catalog? [Open an issue](../../issues/new) with the link and one sentence on what it does better. Concrete beats enthusiastic. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

**MIT with the Commons Clause** — see [LICENSE](LICENSE).

- **You can:** use it in any agent, for personal or commercial work, including paid client projects; modify it; share it for free with the license attached.
- **You can't:** sell it — charge for the skill itself, a repackaged copy, or a paid product or service whose value comes entirely or substantially from it.

Applies to this repo's own contents: the skill, the reference, the catalog and the installer. Third-party skills are governed by their own licenses, listed in [CATALOG.md](CATALOG.md). Versions published before December 2026 were MIT-only and stay that way for anyone who got them then.
