#!/usr/bin/env bash
# One-line installer for Academic PPT Skills
# Supports Antigravity, Claude Code, Codex, Cursor, and project-local .agents/skills/
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --claude
#   curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --all
#   ./install.sh --project

set -euo pipefail

REPO_OWNER="PuppyKnightUniversity"
REPO_NAME="academic-ppt-skills"
REPO_BRANCH="main"
SKILLS=("academic-ppt-craft" "research-survey-slides")

BOLD="\033[1m"
CYAN="\033[36m"
GREEN="\033[32m"
YELLOW="\033[33m"
RED="\033[31m"
RESET="\033[0m"

usage() {
  cat <<'EOF'
Academic PPT Skills — One-Line Installer

Usage:
  install.sh [OPTIONS]

Targets (default: auto-detect installed agents, or --antigravity if none found):
  --antigravity     Install globally to ~/.gemini/config/skills/
  --claude          Install globally to ~/.claude/skills/
  --codex           Install globally to ~/.codex/skills/
  --cursor          Install globally to ~/.cursor/skills/
  --project         Install into current project's ./.agents/skills/
  --all             Install to all detected agent roots (+ Antigravity)
  --dir <PATH>      Install into a custom skills directory
  -h, --help        Show this help message

Examples:
  curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash
  curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --claude
  curl -fsSL https://raw.githubusercontent.com/PuppyKnightUniversity/academic-ppt-skills/main/install.sh | bash -s -- --project
EOF
}

TARGETS=()
INSTALL_ALL=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --antigravity) TARGETS+=("${HOME}/.gemini/config/skills"); shift ;;
    --claude)      TARGETS+=("${HOME}/.claude/skills"); shift ;;
    --codex)       TARGETS+=("${HOME}/.codex/skills"); shift ;;
    --cursor)      TARGETS+=("${HOME}/.cursor/skills"); shift ;;
    --project)     TARGETS+=("$(pwd)/.agents/skills"); shift ;;
    --all)         INSTALL_ALL=true; shift ;;
    --dir)
      [[ $# -lt 2 ]] && { echo -e "${RED}Error: --dir requires a path${RESET}" >&2; exit 1; }
      TARGETS+=("$2"); shift 2 ;;
    -h|--help)     usage; exit 0 ;;
    *)
      echo -e "${RED}Unknown option: $1${RESET}" >&2
      usage
      exit 1 ;;
  esac
done

if [[ "$INSTALL_ALL" == true ]]; then
  TARGETS=(
    "${HOME}/.gemini/config/skills"
    "${HOME}/.claude/skills"
    "${HOME}/.codex/skills"
    "${HOME}/.cursor/skills"
  )
elif [[ ${#TARGETS[@]} -eq 0 ]]; then
  # Auto-detect existing agent config directories; default to Antigravity
  [[ -d "${HOME}/.gemini" ]] && TARGETS+=("${HOME}/.gemini/config/skills")
  [[ -d "${HOME}/.claude" ]] && TARGETS+=("${HOME}/.claude/skills")
  [[ -d "${HOME}/.codex"  ]] && TARGETS+=("${HOME}/.codex/skills")
  if [[ ${#TARGETS[@]} -eq 0 ]]; then
    TARGETS+=("${HOME}/.gemini/config/skills")
  fi
fi

# Resolve source skills directory (local checkout vs remote tarball)
TMP_DIR=""
cleanup() { [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]] && rm -rf "$TMP_DIR"; }
trap cleanup EXIT

SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [[ -n "$SCRIPT_DIR" && -d "${SCRIPT_DIR}/skills/academic-ppt-craft" ]]; then
  SRC_SKILLS="${SCRIPT_DIR}/skills"
  echo -e "${CYAN}${BOLD}Using local repository:${RESET} ${SCRIPT_DIR}"
else
  TMP_DIR="$(mktemp -d)"
  TAR_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/refs/heads/${REPO_BRANCH}.tar.gz"
  echo -e "${CYAN}${BOLD}Downloading Academic PPT Skills...${RESET}"
  curl -fsSL "$TAR_URL" | tar -xz -C "$TMP_DIR"
  SRC_SKILLS="${TMP_DIR}/${REPO_NAME}-${REPO_BRANCH}/skills"
  if [[ ! -d "$SRC_SKILLS" ]]; then
    echo -e "${RED}Error: downloaded archive did not contain skills/ directory.${RESET}" >&2
    exit 1
  fi
fi

# Deduplicate targets and install
INSTALLED_TARGETS=()
for dest in "${TARGETS[@]}"; do
  mkdir -p "$dest"
  for skill in "${SKILLS[@]}"; do
    rm -rf "${dest}/${skill}"
    cp -R "${SRC_SKILLS}/${skill}" "${dest}/${skill}"
    if [[ -d "${dest}/${skill}/scripts" ]]; then
      chmod +x "${dest}/${skill}/scripts/"*.py "${dest}/${skill}/scripts/"*.swift 2>/dev/null || true
    fi
  done
  INSTALLED_TARGETS+=("$dest")
done

echo ""
echo -e "${GREEN}${BOLD}✓ Successfully installed Academic PPT Skills!${RESET}"
for dest in "${INSTALLED_TARGETS[@]}"; do
  echo -e "  ${BOLD}→${RESET} ${dest}/academic-ppt-craft"
  echo -e "  ${BOLD}→${RESET} ${dest}/research-survey-slides"
done
echo ""
echo -e "${YELLOW}Next step:${RESET} Start a new chat in your AI agent and ask it to build a defense deck, conference oral, or multi-paper group-meeting survey!"
