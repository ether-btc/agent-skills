---
name: example-skill
description: Demonstrates the complete SKILL.md format for contributors. Use when creating a new skill or understanding the skill structure. Triggers on "create a skill", "new skill template", or "how do skills work".
---

# Example Skill

## Overview

This skill demonstrates the complete SKILL.md format used in this repository. It serves as a reference template for contributors creating new skills and helps AI agents understand how to properly invoke and execute skills.

**Why this matters:** A well-formatted skill ensures consistent behavior across different AI agents and makes the repository maintainable as it grows.

## When to Use

- Creating a new skill for the repository
- Understanding the structure of existing skills
- Verifying that a new skill follows the correct format
- Onboarding new contributors to the skill system

**When NOT to use:**

- For actual implementation tasks (use specific skills like `spec-driven-development`)
- As a general-purpose utility (this is a meta-skill for documentation)

## The Workflow

### Step 1: Check the Skill Directory

Every skill lives in its own directory under `skills/`:

```
skills/
  skill-name/
    SKILL.md           # Required: The skill definition
    supporting-file.md # Optional: Reference material
    scripts/           # Optional: Executable scripts
      script-name.sh  # Bash scripts (preferred)
```

### Step 2: Write the Frontmatter

Every SKILL.md must start with YAML frontmatter:

```yaml
---
name: skill-name-with-hyphens
description: Guides agents through [task]. Use when [trigger conditions].
---
```

**Rules:**

- `name`: Lowercase, hyphen-separated. Must match the directory name.
- `description`: Start with what the skill does in third person, then include "Use when" trigger conditions. Include both *what* and *when*. Maximum 1024 characters.

### Step 3: Add Standard Sections

Structure the skill body with these recommended sections:

1. **Overview** — One-two sentences explaining what this skill does
2. **When to Use** — Bullet list of triggering conditions and exclusions
3. **The Workflow / Process** — Numbered steps the agent follows
4. **Common Rationalizations** — Excuses + rebuttals table
5. **Red Flags** — Observable signs of violations
6. **Verification** — Exit criteria checklist

### Step 4: Create Supporting Files (If Needed)

Create supporting files only when:

- Reference material exceeds 100 lines
- Code tools or scripts are needed
- Checklists are long enough to justify separate files

### Step 5: Package for Distribution

After creating the skill:

```bash
cd skills
zip -r skill-name.zip skill-name/
```

## Example Frontmatter Fields

This table shows all supported frontmatter fields:

| Field | Required | Description |
|-------|----------|-------------|
| `name` | Yes | Lowercase, hyphen-separated. Must match directory name. |
| `description` | Yes | Third person description + "Use when" triggers |
| `user-invocable` | No | When true, appears as slash command in Claude Code |
| `model` | No | Override default Claude model for this skill |

## Common Rationalizations

| Rationalization | Reality |
|----------------|---------|
| "I'll just copy an existing skill" | Copying is fine, but verify the source skill follows the current format. Formats evolve. |
| "This skill is simple, no need for all sections" | Even simple skills benefit from When NOT to Use and Verification sections |
| "I'll add rationalizations later" | Rationalizations are most valuable when written during initial creation, not after |

## Red Flags

- SKILL.md missing from the skill directory
- `name` in frontmatter doesn't match directory name
- Description doesn't include "Use when" trigger conditions
- No Verification section or exit criteria
- References to non-existent scripts or files

## Verification

After creating or modifying a skill, confirm:

- [ ] Frontmatter has valid YAML with `name` and `description`
- [ ] `name` matches the directory name exactly
- [ ] `description` starts with third-person verb and includes "Use when" triggers
- [ ] All referenced files and scripts exist
- [ ] All sections are present (Overview, When to Use, Process, Rationalizations, Red Flags, Verification)
- [ ] Skill is under 500 lines (reference files for longer content)
- [ ] If including scripts: they use `#!/bin/bash`, `set -e`, write status to stderr, output JSON to stdout
