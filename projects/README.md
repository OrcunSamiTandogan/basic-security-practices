# Project Tracking

This folder is for tracking security implementation progress across your different projects.

## Purpose

Track which security measures have been applied to each of your projects (OST, SenlikBuddy, etc.) without exposing sensitive information in the Git repository.

## How It Works

1. **Copy the template:** `cp project_example.md my-project-name.md`
2. **Fill in the details:** Update the file with your project info
3. **Track progress:** Check off completed items as you implement security
4. **Git ignore:** Actual project files are in `.gitignore` - only the template is committed

## Files in This Folder

- `README.md` - This file (instructions)
- `project_example.md` - Template for new projects ✅ (committed to Git)
- `*.md` files (your actual projects) - ❌ NOT committed (in .gitignore)

## Quick Start

```bash
# Create a new project tracking file
cd projects/
cp project_example.md ost-project.md

# Edit with your project details
nano ost-project.md

# Track your progress by checking off items
# This file stays LOCAL only (not pushed to Git)
```

## What Gets Committed to Git

✅ **Committed (safe to share):**
- `README.md` - These instructions
- `project_example.md` - The template
- `.gitkeep` - Keeps folder in Git

❌ **NOT Committed (stays local):**
- `*.md` files except `project_example.md`
- Any actual project names or details
- VPS IP addresses, domain names, etc.

## Security Note

The `.gitignore` in the root folder protects your actual project files from being committed. You can safely track:
- ✅ Progress checkboxes
- ✅ Implementation dates
- ✅ Notes about what you did

But keep out:
- ❌ Passwords or credentials
- ❌ API keys
- ❌ Internal IP addresses
- ❌ Sensitive configuration details

## Example Usage

```bash
# OST Project tracking
projects/ost-project.md          # Local only

# SenlikBuddy Project tracking
projects/senlikbuddy-project.md  # Local only

# New VPS tracking
projects/vps-production-01.md    # Local only
```

All these files stay on your local machine and are NOT pushed to GitHub.

## Viewing All Projects

```bash
# List all tracked projects
ls -1 projects/*.md

# View a project's progress
cat projects/ost-project.md

# Count completed items
grep -c "\[x\]" projects/ost-project.md
```

## Syncing Across VPS

**Important:** Project tracking files are LOCAL to each VPS.

If you want to sync project status across multiple VPS:

```bash
# Option 1: Manual copy (secure way)
scp projects/ost-project.md user@other-vps:/path/to/security-framework/projects/

# Option 2: Private Git repo (if you need to sync)
# Create a separate PRIVATE repo for project tracking
# Keep sensitive project info there
```

## Best Practices

1. **One file per project** - Don't mix multiple projects in one file
2. **Update regularly** - Check off items as you complete them
3. **Add notes** - Document what you did and why
4. **Date everything** - Record when security measures were applied
5. **Review quarterly** - Re-audit your projects every 3 months

## Template Variables

When copying `project_example.md`, replace these placeholders:

- `[PROJECT_NAME]` → Your project name (e.g., "OST Project")
- `[TECH_STACK]` → Your stack (e.g., "Next.js + FastAPI + MongoDB")
- `[DOMAIN]` → Your domain (e.g., "example.com")
- `[START_DATE]` → When you started security implementation
- `[PRODUCTION_URL]` → Your production URL

## Support

Questions? Check the main repository README or open an issue.

---

**Remember:** Only `project_example.md` is tracked in Git. Your actual project files stay private! 🔒
