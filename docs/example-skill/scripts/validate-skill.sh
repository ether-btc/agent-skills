#!/bin/bash
set -e

# Example skill script demonstrating proper script format
# This script validates a SKILL.md file for format compliance

SKILL_FILE="${1:-SKILL.md}"
ERRORS=0

echo "Validating: $SKILL_FILE" >&2

# Check file exists
if [ ! -f "$SKILL_FILE" ]; then
    echo "ERROR: File not found: $SKILL_FILE" >&2
    exit 1
fi

# Check frontmatter has required fields
if ! grep -q "^name:" "$SKILL_FILE"; then
    echo "ERROR: Missing 'name' in frontmatter" >&2
    ERRORS=$((ERRORS + 1))
fi

if ! grep -q "^description:" "$SKILL_FILE"; then
    echo "ERROR: Missing 'description' in frontmatter" >&2
    ERRORS=$((ERRORS + 1))
fi

# Check for required sections
for section in "Overview" "When to Use" "Verification"; do
    if ! grep -q "## $section" "$SKILL_FILE"; then
        echo "WARNING: Missing '## $section' section" >&2
    fi
done

# Output JSON result
if [ $ERRORS -eq 0 ]; then
    echo "{\"status\": \"pass\", \"file\": \"$SKILL_FILE\", \"errors\": 0}"
else
    echo "{\"status\": \"fail\", \"file\": \"$SKILL_FILE\", \"errors\": $ERRORS}"
    exit 1
fi
