#!/usr/bin/env bash
#
# Installs pro-design-skill into any agent that reads SKILL.md and, optionally,
# the third-party design skills it conducts — fetched from their own upstream
# repos so authors keep the credit.
#
#   ./install.sh                  main skill → Claude Code if ~/.claude exists, else ~/.agents/skills
#   ./install.sh --agent <name>   claude | agents | codex | gemini | antigravity | cursor | copilot | opencode | all
#   ./install.sh --with-catalog   + every auto-installable skill in CATALOG.md
#   ./install.sh --list           show what --with-catalog would fetch, install nothing
#   ./install.sh --print          print the skill as one markdown file (for agents without skills)
#   ./install.sh --zip            build pro-design-skill.zip here (for chat apps that take a skill upload)
#   ./install.sh --force          overwrite skills that are already installed
#   ./install.sh --dir <path>     install into any directory (overrides --agent)
#
# ~/.agents/skills is the shared path read by Codex, Gemini CLI, Cursor, GitHub
# Copilot, OpenCode and others. --agent all = Claude Code + that shared path.
# Nothing is ever deleted. An already-installed skill is skipped unless --force,
# and --force replaces only that one directory.

set -euo pipefail

SKILL_NAME="pro-design-skill"
AGENT="auto"
CUSTOM_DIR=""
WITH_CATALOG=0
FORCE=0
LIST_ONLY=0
PRINT_ONLY=0
ZIP_ONLY=0
REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${REPO_ROOT}/skills/${SKILL_NAME}"

# name|repo|path-inside-repo
CATALOG_SKILLS=(
  "emil-design-eng|emilkowalski/skills|skills/emil-design-eng"
  "apple-design|emilkowalski/skills|skills/apple-design"
  "animation-vocabulary|emilkowalski/skills|skills/animation-vocabulary"
  "find-animation-opportunities|emilkowalski/skills|skills/find-animation-opportunities"
  "improve-animations|emilkowalski/skills|skills/improve-animations"
  "review-animations|emilkowalski/skills|skills/review-animations"
  "pick-ui-library|emilkowalski/skills|skills/pick-ui-library"
  "prototype|emilkowalski/skills|skills/prototype"
  "impeccable|pbakaus/impeccable|plugin/skills/impeccable"
  "ui-ux-pro-max|nextlevelbuilder/ui-ux-pro-max-skill|.claude/skills/ui-ux-pro-max"
  "design-taste-frontend|Leonxlnx/taste-skill|skills/taste-skill"
  "shadcn|shadcn-ui/ui|skills/shadcn"
  "vercel-react-best-practices|vercel-labs/agent-skills|skills/react-best-practices"
)

bold()  { printf '\033[1m%s\033[0m\n' "$*"; }
info()  { printf '  %s\n' "$*"; }
warn()  { printf '  \033[33m!\033[0m %s\n' "$*"; }
ok()    { printf '  \033[32m+\033[0m %s\n' "$*"; }
skip()  { printf '  \033[2m=\033[0m %s\n' "$*"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --agent)        AGENT="${2:?--agent needs a name}"; shift ;;
    --dir)          CUSTOM_DIR="${2:?--dir needs a path}"; shift ;;
    --with-catalog) WITH_CATALOG=1 ;;
    --force)        FORCE=1 ;;
    --list)         LIST_ONLY=1 ;;
    --print)        PRINT_ONLY=1 ;;
    --zip)          ZIP_ONLY=1 ;;
    -h|--help)      sed -n '2,20p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *)              echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

# agent_dir <agent> — the personal skills directory for one agent
agent_dir() {
  case "$1" in
    claude)   echo "${HOME}/.claude/skills" ;;
    agents)   echo "${HOME}/.agents/skills" ;;
    codex)    echo "${HOME}/.codex/skills" ;;
    gemini)   echo "${HOME}/.gemini/skills" ;;
    antigravity) echo "${HOME}/.gemini/config/skills" ;;
    cursor)   echo "${HOME}/.cursor/skills" ;;
    copilot)  echo "${HOME}/.copilot/skills" ;;
    opencode) echo "${HOME}/.config/opencode/skills" ;;
    *)        echo "unknown agent: $1 (claude | agents | codex | gemini | antigravity | cursor | copilot | opencode | all)" >&2; exit 2 ;;
  esac
}

# --print: one self-contained markdown file, frontmatter stripped, reference inlined.
if [ "$PRINT_ONLY" = 1 ]; then
  awk 'NR==1 && /^---$/ {fm=1; next} fm && /^---$/ {fm=0; next} !fm' "${SKILL_SRC}/SKILL.md"
  printf '\n\n---\n\n'
  sed 's/^# /## /' "${SKILL_SRC}/reference.md"
  exit 0
fi

# --zip: the skill folder as one archive, for apps that install a skill by upload.
if [ "$ZIP_ONLY" = 1 ]; then
  command -v zip >/dev/null || { echo "zip is required for --zip" >&2; exit 1; }
  out="${PWD}/${SKILL_NAME}.zip"
  rm -f -- "$out"
  (cd "${REPO_ROOT}/skills" && zip -qr "$out" "$SKILL_NAME" -x '*.DS_Store')
  ok "$out"
  exit 0
fi

if [ -n "$CUSTOM_DIR" ]; then
  TARGETS=("$CUSTOM_DIR")
elif [ "$AGENT" = "all" ]; then
  TARGETS=("$(agent_dir claude)" "$(agent_dir agents)")
elif [ "$AGENT" = "auto" ]; then
  if [ -d "${HOME}/.claude" ]; then TARGETS=("$(agent_dir claude)"); else TARGETS=("$(agent_dir agents)"); fi
else
  TARGETS=("$(agent_dir "$AGENT")")
fi

if [ "$LIST_ONLY" = 1 ]; then
  bold "--with-catalog would install ${#CATALOG_SKILLS[@]} skills into: ${TARGETS[*]}"
  for entry in "${CATALOG_SKILLS[@]}"; do
    IFS='|' read -r name repo _ <<< "$entry"
    printf '  %-30s %s\n' "$name" "https://github.com/${repo}"
  done
  echo
  info "Unattributed skills are listed in CATALOG.md and are never fetched automatically."
  exit 0
fi

# install_dir <source> <name> <target> — copy one skill directory, honouring --force
install_dir() {
  local src="$1" name="$2" dest="${3}/${2}"
  if [ ! -d "$src" ]; then
    warn "${name}: not found upstream — its repo layout may have changed"
    return 1
  fi
  if [ -d "$dest" ] && [ "$FORCE" != 1 ]; then
    skip "${name} already installed in ${3} (--force to replace)"
    return 0
  fi
  rm -rf -- "$dest"
  # -L dereferences: some repos ship a skill as a symlink into a shared directory,
  # and copying the link itself would land a dangling pointer in the skills dir.
  cp -RL -- "$src" "$dest"
  if [ ! -f "${dest}/SKILL.md" ]; then
    warn "${name}: installed but has no SKILL.md — upstream layout may have changed"
    return 1
  fi
  ok "${name} → ${3}"
}

for target in "${TARGETS[@]}"; do
  mkdir -p -- "$target"
done

bold "Installing ${SKILL_NAME}"
for target in "${TARGETS[@]}"; do
  install_dir "$SKILL_SRC" "$SKILL_NAME" "$target"
done

if [ "$WITH_CATALOG" != 1 ]; then
  echo
  info "Catalog skills not installed. Run with --with-catalog to add them,"
  info "or --list to see what that would fetch."
  exit 0
fi

command -v git >/dev/null || { echo "git is required for --with-catalog" >&2; exit 1; }

WORK="$(mktemp -d)"
trap 'rm -rf -- "$WORK"' EXIT

repo_count="$(printf '%s\n' "${CATALOG_SKILLS[@]}" | cut -d'|' -f2 | sort -u | wc -l | tr -d ' ')"
echo
bold "Fetching catalog skills from upstream"
info "${repo_count} shallow clones. Give it a few minutes."

for entry in "${CATALOG_SKILLS[@]}"; do
  IFS='|' read -r name repo path <<< "$entry"

  clone="${WORK}/${repo//\//__}"
  if [ ! -d "$clone" ]; then
    info "→ ${repo}"
    if ! git clone --depth 1 --quiet "https://github.com/${repo}.git" "$clone" 2>/dev/null; then
      warn "could not clone ${repo} — skipping its skills"
      mkdir -p "$clone"   # mark as attempted so we don't retry per skill
      continue
    fi
  fi

  for target in "${TARGETS[@]}"; do
    install_dir "${clone}/${path}" "$name" "$target" || true
  done
done

echo
bold "Done."
info "Restart your agent to pick the skills up."
info "Licenses and attribution for every skill above: CATALOG.md"
