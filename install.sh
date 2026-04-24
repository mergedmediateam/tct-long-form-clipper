#!/usr/bin/env bash
# TCT Long-Form Clipper — one-command installer (Mac / Linux / WSL / Git Bash)
#
# Usage:
#   bash <(curl -fsSL https://raw.githubusercontent.com/mergedmediateam/tct-long-form-clipper/main/install.sh)
# Or from a local clone:
#   bash install.sh

set -euo pipefail

REPO_URL="https://github.com/mergedmediateam/tct-long-form-clipper"
RAW_URL="https://raw.githubusercontent.com/mergedmediateam/tct-long-form-clipper/main"
SKILL_NAME="tct-long-form-clipper"
RELATED_SKILLS=(viral-reel-pipeline video-analyzer script publish)

# Detect skills directory
if [[ -n "${CLAUDE_SKILLS_DIR:-}" ]]; then
  SKILLS_DIR="$CLAUDE_SKILLS_DIR"
elif [[ "$OSTYPE" == "darwin"* ]] || [[ "$OSTYPE" == "linux-gnu"* ]]; then
  SKILLS_DIR="$HOME/.claude/skills"
else
  SKILLS_DIR="$HOME/.claude/skills"
fi

echo "→ Skills directory: $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"

# Work inside a temp clone
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

echo "→ Cloning $REPO_URL"
if ! command -v git &>/dev/null; then
  echo "ERROR: git is required. Install git and re-run."
  exit 1
fi
git clone --depth 1 "$REPO_URL.git" "$TMPDIR/repo"

# Copy main skill
echo "→ Installing skill: $SKILL_NAME"
rm -rf "$SKILLS_DIR/$SKILL_NAME"
cp -r "$TMPDIR/repo" "$SKILLS_DIR/$SKILL_NAME"
rm -rf "$SKILLS_DIR/$SKILL_NAME/.git"

# Move related-skills into the parent skills dir (not nested under the main skill)
if [[ -d "$SKILLS_DIR/$SKILL_NAME/related-skills" ]]; then
  for rs in "${RELATED_SKILLS[@]}"; do
    if [[ -d "$SKILLS_DIR/$SKILL_NAME/related-skills/$rs" ]]; then
      echo "→ Installing related skill: $rs"
      rm -rf "$SKILLS_DIR/$rs"
      cp -r "$SKILLS_DIR/$SKILL_NAME/related-skills/$rs" "$SKILLS_DIR/$rs"
    fi
  done
fi

cat <<EOF

✅ Installed at $SKILLS_DIR/$SKILL_NAME

Next steps — ALL REQUIRE HUMAN ACTION (the installer cannot do these for you):

  1. Restart Claude Code so the new skill is loaded.
  2. Connect the Notion and Chrome MCPs in Claude Code settings.
  3. Install and authenticate rclone (see SETUP.md).
  4. Log into Opus.pro, Hyperframes, Higgsfield, and Envato/Artlist in your Chrome profile.
  5. Install the Inter font: https://fonts.google.com/specimen/Inter
  6. Confirm you have Google Drive access to the TCT Drive tree (see README.md → ACCESS REQUIREMENTS).

Open $SKILLS_DIR/$SKILL_NAME/SETUP.md for the full checklist.
EOF
