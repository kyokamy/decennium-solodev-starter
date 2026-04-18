#!/usr/bin/env bash
#
# Decennium Solo-Dev Starter — setup script
# Installs BMAD into the current repo and applies our overlay.
#
# Run from the repo root:
#   ./setup.sh

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

echo "═══════════════════════════════════════════════════════════════"
echo "  Decennium Solo-Dev Starter — setup"
echo "═══════════════════════════════════════════════════════════════"
echo

# ── 1. Sanity checks ─────────────────────────────────────────────
command -v node >/dev/null || { echo "✘ Node.js not found. Install Node 22+ first."; exit 1; }
command -v npx  >/dev/null || { echo "✘ npx not found. Install Node 22+ first."; exit 1; }

NODE_MAJOR=$(node -p "process.versions.node.split('.')[0]")
if [ "$NODE_MAJOR" -lt 20 ]; then
  echo "✘ Node ${NODE_MAJOR} detected. BMAD requires Node 20+."
  exit 1
fi
echo "✓ Node $(node --version)"

# ── 2. Install BMAD ───────────────────────────────────────────────
if [ -d "bmad" ] || [ -d "_bmad" ]; then
  echo "✓ BMAD already installed — skipping installer."
  echo "  (To reinstall, delete the BMAD directory and re-run this script.)"
else
  echo
  echo "→ Installing BMAD via canonical installer (bmad-code-org/BMAD-METHOD)..."
  echo "  This pulls the latest upstream — no fork, no snapshot."
  echo "  The installer is interactive. When prompted, choose:"
  echo "    - Module: bmm (BMAD Method) — recommended default"
  echo "    - User skill level: your honest answer"
  echo "    - Communication language: your preference"
  echo "    - IDE / tool integration: include 'Claude Code' so slash-commands"
  echo "      land in .claude/commands/ automatically"
  echo
  read -rp "Press Enter to continue..."
  npx bmad-method install
fi

# ── 3. Copy settings if needed ───────────────────────────────────
if [ ! -f ".claude/settings.local.json" ]; then
  if [ -f ".claude/settings.example.json" ]; then
    cp .claude/settings.example.json .claude/settings.local.json
    echo "✓ Created .claude/settings.local.json from example"
    echo "  Edit it to match your stack and commands."
  fi
else
  echo "✓ .claude/settings.local.json already exists — leaving alone."
fi

# ── 4. Done ───────────────────────────────────────────────────────
echo
echo "═══════════════════════════════════════════════════════════════"
echo "  Setup complete."
echo "═══════════════════════════════════════════════════════════════"
echo
echo "Next steps:"
echo "  1. Edit CLAUDE.md — fill in [FILL IN] markers for your project"
echo "  2. Open Claude Code:  claude"
echo "  3. Read docs/GETTING-STARTED.md for the first-project walkthrough"
echo
echo "When ready, open BMAD party mode:"
echo "  > /bmad-master"
echo "  > PM"
echo "  > I want to build [your idea]. Help me scope it."
echo
