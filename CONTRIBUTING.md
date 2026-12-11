# Contributing

## Adding a skill to the catalog

Open an issue with:

- the link to its **canonical** repo, not a mirror
- one sentence on what it does that nothing already in the catalog does
- its license

A skill gets in if it beats something already listed, not if it merely exists. The catalog is short on purpose — a list of forty skills is a list nobody installs.

A skill goes into the `auto` sections (and into `install.sh`) only when it has a canonical upstream repo and a named author. Where that repo states no license, the catalog says so out loud and `install.sh` still fetches from upstream rather than vendoring a copy. A skill whose author can't be found lands in [Unattributed](CATALOG.md#unattributed) and is never fetched at all.

## Claiming a skill

If one of the skills under **Unattributed** is yours, open an issue saying so and link the original. It moves into a proper section with your name and your repo, and `install.sh` starts fetching from you instead of telling people to find it themselves.

No proof ceremony — a link from an account that plausibly owns the work is enough. If two people claim the same skill, both get listed until it's sorted out.

## Removing a skill

If you'd rather your work not be listed here at all, open an issue and it comes out. No argument.

## Changing the skill itself

`SKILL.md` is the product, so changes to it need a reason beyond taste:

- **The gate is not negotiable.** Adding a ninth item is a discussion; making an item optional, adding an N/A escape, or letting the model self-award draft mode is not. Every one of those was already tried and every one of them turns into "I used best practices" within a week.
- **New rules need a failure they prevent.** "Don't use Inter" is in there because of what shipped before it was. If you can't name what goes wrong without your rule, it's a preference, and preferences belong in a style preset.
- **No personal or project data.** No names of people, clients, brands or private paths — the skill is generic, a project brings its own brand kit.
- **Keep it terse.** The file is loaded into a context window on every design task. A paragraph that doesn't change a decision is a paragraph that costs tokens for nothing.

## Testing install.sh

```bash
./install.sh --list                     # no side effects
./install.sh --print | head             # no side effects
./install.sh --zip                      # writes pro-design-skill.zip in the current directory
./install.sh --dir /tmp/test-skills --with-catalog
```

`--dir` keeps your real skills directories untouched.

## Keeping it universal

The skill has to work in every agent that reads `SKILL.md`. So in `SKILL.md`:

- name MCP tools as `server.tool` (`21st.find`), never in one client's spelling (`mcp__21st__find`);
- write paths through `$SKILLS`, never one agent's directory;
- every optional source needs a stated fallback for when it isn't installed;
- frontmatter stays inside the [Agent Skills spec](https://agentskills.io): `name`, `description`, `license`, `compatibility`, `metadata`.
