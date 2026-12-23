#!/usr/bin/env bash
#
# setup_repo.sh - create (or update) the git repository for Keymap.
#
# The project folder is detected from the location of THIS script, so it
# works no matter where you run it from:
#     ./setup_repo.sh            (from the project folder)
#     ~/projects/keymap/setup_repo.sh   (from anywhere)
#
# Usage: setup_repo.sh [options]
#   -b, --branch NAME    Branch name to use (default: main)
#   -r, --remote URL     Add this URL as the "origin" remote
#   -p, --push           Push the branch and tags to origin (needs --remote or an existing origin)
#   -v, --version X.Y.Z  Version to tag (default: newest version in CHANGELOG.md, else 0.1.0)
#   -h, --help           Show this help
#
set -euo pipefail

# --- Locate the project (the folder this script lives in) -------------------
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$PROJECT_DIR"

BRANCH="main"
REMOTE_URL=""
DO_PUSH=0
VERSION=""

say()  { printf '\033[1;36m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mwarning:\033[0m %s\n' "$*" >&2; }
die()  { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }
usage(){ sed -n '2,16p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }

# --- Parse options -----------------------------------------------------------
while [[ $# -gt 0 ]]; do
  case "$1" in
    -b|--branch)  [[ $# -ge 2 ]] || die "$1 needs a value"; BRANCH="$2"; shift 2 ;;
    -r|--remote)  [[ $# -ge 2 ]] || die "$1 needs a value"; REMOTE_URL="$2"; shift 2 ;;
    -v|--version) [[ $# -ge 2 ]] || die "$1 needs a value"; VERSION="$2"; shift 2 ;;
    -p|--push)    DO_PUSH=1; shift ;;
    -h|--help)    usage; exit 0 ;;
    *)            die "Unknown option: $1 (try --help)" ;;
  esac
done

# --- Checks ------------------------------------------------------------------
command -v git >/dev/null 2>&1 || die "git is not installed. On Zorin/Ubuntu run: sudo apt update && sudo apt install -y git"

for f in keymap.html README.md CHANGELOG.md; do
  [[ -f "$f" ]] || die "Missing $f in $PROJECT_DIR"
done

if [[ -z "$VERSION" ]]; then
  VERSION="$(grep -m1 -oP '^## \[\K[0-9]+\.[0-9]+\.[0-9]+' CHANGELOG.md || true)"
  VERSION="${VERSION:-0.1.0}"
fi
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || die "Version must look like 1.2.3 (got: $VERSION)"
TAG="v$VERSION"

say "Project folder: $PROJECT_DIR"

# --- Project scaffolding -----------------------------------------------------
mkdir -p docs/screenshots
[[ -f docs/screenshots/.gitkeep ]] || : > docs/screenshots/.gitkeep

if [[ ! -f .gitignore ]]; then
  say "Creating .gitignore"
  cat > .gitignore <<'EOF'
# Editors and OS files
*~
*.swp
.vscode/
.idea/
.DS_Store
Thumbs.db

# Logs and scratch files
*.log
*.tmp
node_modules/
EOF
fi

# --- Initialise the repository ----------------------------------------------
TOP=""
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  TOP="$(git rev-parse --show-toplevel)"
fi

if [[ "$TOP" == "$PROJECT_DIR" ]]; then
  say "Git repository already exists here - keeping it"
else
  [[ -z "$TOP" ]] || warn "This folder is inside another repository ($TOP); creating a separate one here."
  say "Initialising git repository on branch '$BRANCH'"
  if ! git init -b "$BRANCH" >/dev/null 2>&1; then
    git init >/dev/null
    git symbolic-ref HEAD "refs/heads/$BRANCH"
  fi
fi

# --- Identity (needed for commits) ------------------------------------------
if [[ -z "$(git config user.name || true)" || -z "$(git config user.email || true)" ]]; then
  if [[ -t 0 ]]; then
    say "Git needs your name and email for commits (saved for this repository only)"
    read -rp "  Name:  " GIT_NAME
    read -rp "  Email: " GIT_EMAIL
    [[ -n "$GIT_NAME" && -n "$GIT_EMAIL" ]] || die "Name and email are required"
    git config user.name  "$GIT_NAME"
    git config user.email "$GIT_EMAIL"
  else
    die "git user.name / user.email are not set. Run: git config --global user.name \"Your Name\" && git config --global user.email you@example.com"
  fi
fi

# --- Commit ------------------------------------------------------------------
git add -A
if git rev-parse --verify HEAD >/dev/null 2>&1; then
  if git diff --cached --quiet; then
    say "No changes to commit"
  else
    say "Committing changes"
    git commit -q -m "Update Keymap"
  fi
else
  say "Creating the first commit"
  git commit -q -m "Initial commit: Keymap $VERSION"
fi

# --- Tag the release ---------------------------------------------------------
if git rev-parse -q --verify "refs/tags/$TAG" >/dev/null; then
  say "Tag $TAG already exists - leaving it"
else
  say "Tagging $TAG"
  git tag -a "$TAG" -m "Keymap $VERSION"
fi

# --- Remote ------------------------------------------------------------------
if [[ -n "$REMOTE_URL" ]]; then
  if git remote get-url origin >/dev/null 2>&1; then
    EXISTING="$(git remote get-url origin)"
    [[ "$EXISTING" == "$REMOTE_URL" ]] || warn "origin already points to $EXISTING; not changing it"
  else
    say "Adding remote origin -> $REMOTE_URL"
    git remote add origin "$REMOTE_URL"
  fi
fi

if [[ "$DO_PUSH" -eq 1 ]]; then
  git remote get-url origin >/dev/null 2>&1 || die "No origin remote. Use --remote URL"
  say "Pushing $(git symbolic-ref --short HEAD) and tags to origin"
  git push -u origin "$(git symbolic-ref --short HEAD)" --follow-tags
fi

say "Done."
git --no-pager log --oneline --decorate -n 5
echo
echo "Next steps:"
echo "  - Add screenshots to docs/screenshots/ (see README.md for the file names)."
echo "  - To publish: ./setup_repo.sh --remote git@github.com:YOU/keymap.git --push"
