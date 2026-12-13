#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: newwriteup \"Writeup Title\""
  exit 1
fi

TITLE="$*"

# Generate a clean slug (URL-friendly)
SLUG="$(echo "$TITLE" \
  | tr '[:upper:]' '[:lower:]' \
  | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"

DATE="$(date '+%Y-%m-%d')"
FILE="content/writeups/${SLUG}.md"

if [ -f "$FILE" ]; then
  echo "Error: file already exists: $FILE"
  exit 1
fi

mkdir -p content/writeups

cat > "$FILE" <<EOF2
---
title: "${TITLE}"
date: ${DATE}
draft: true
tags:
  - writeup
  - web
  - ctf
---

## TL;DR
- 

## Target
- Platform:
- Scope:
- Objective:

## Recon
### Nmap
\`\`\`bash
nmap -sC -sV -oN nmap.txt <target>
\`\`\`

## Enumeration
- 

## Exploitation
### Vulnerability
- **Type:**
- **Impact:**
- **Proof:**

\`\`\`bash
# commands used
\`\`\`

## Post-Exploitation
- 

## Remediation
- 

## Notes / Lessons Learned
- 
EOF2

echo "✅ Created writeup: $FILE"
echo "Tip: set draft: false when ready to publish."
