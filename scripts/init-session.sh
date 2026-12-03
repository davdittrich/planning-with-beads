#!/bin/bash
# Initialize Beads planning for a new session
# Usage: ./init-session.sh

set -e

echo "Initializing Beads planning..."

if [ ! -d ".beads" ]; then
    bd init
    echo "✓ Initialized Beads"
else
    echo "Beads database already exists."
fi

# No placeholder tickets: bin/bd refuses a body that fails the template (obs 0307).
echo ""
echo "Beads planning initialized! Write each ticket from templates/task_template.md or templates/epic_template.md:"
echo "bd create \"<title>\" --body-file <file>. Then run 'bd ready'."
