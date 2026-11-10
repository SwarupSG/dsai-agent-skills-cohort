#!/bin/sh
# check-skills.sh
#
# The verification command for the agent instruction files program.
# It prints how many skills are visible from the current folder, where they
# are, and which instruction file an assistant reads here. It needs no server
# and no network.
#
# Run it twice. Once from your home folder, and once inside your chatbot
# folder. Write down the number each time.
#
# Works on macOS and on the Windows Subsystem for Linux.
#
# Two defects were fixed on 10 November 2026, and both are marked below.

# ---------------------------------------------------------------- list skills
#
# `find -L` follows symlinks. Without the -L a symlinked skill is invisible,
# and module E tells learners to reach Claude Code with exactly such a
# symlink. A machine with 22 symlinked skills reported 0 before this fix.

list_skills_in() {
    # $1 is a directory. Prints the folder name of each skill one level inside it.
    if [ -d "$1" ]; then
        find -L "$1" -mindepth 2 -maxdepth 2 -name 'SKILL.md' 2>/dev/null \
            | sed 's#/SKILL\.md$##' \
            | sed 's#.*/##'
    fi
}

count_lines() {
    # Counts non-empty lines on standard input. Prints 0 for empty input.
    grep -c '[^[:space:]]' 2>/dev/null || true
}

GLOBAL_DIRS="$HOME/.agents/skills $HOME/.claude/skills $HOME/.config/opencode/skills"

# Unique folder names, because a skill reachable by two paths is still one
# skill. After module E's symlink the same skill sits in two global folders.
GLOBAL_NAMES=$(for d in $GLOBAL_DIRS; do list_skills_in "$d"; done | sort -u)
GLOBAL_TOTAL=$(printf '%s\n' "$GLOBAL_NAMES" | count_lines)

# The walk stops at the home directory. Without that stop it reaches
# $HOME/.agents/skills, which is the GLOBAL folder, and counts those skills a
# second time as project skills. Every learner works below their home
# directory, so the defect fired for everybody. Fixed 10 November 2026.
PROJECT_NAMES=""
PROJECT_ROOT=""
dir=$(pwd)
while [ -n "$dir" ] && [ "$dir" != "/" ] && [ "$dir" != "$HOME" ]; do
    for sub in .agents/skills .claude/skills .opencode/skills; do
        found=$(list_skills_in "$dir/$sub")
        if [ -n "$found" ]; then
            PROJECT_NAMES="$PROJECT_NAMES
$found"
            if [ -z "$PROJECT_ROOT" ]; then PROJECT_ROOT="$dir"; fi
        fi
    done
    dir=$(dirname "$dir")
done
PROJECT_TOTAL=$(printf '%s\n' "$PROJECT_NAMES" | sort -u | count_lines)

TOTAL=$((GLOBAL_TOTAL + PROJECT_TOTAL))

# ------------------------------------------------------ find the instruction file

INSTRUCTION_FILE="none found"
dir=$(pwd)
while [ -n "$dir" ] && [ "$dir" != "/" ]; do
    if [ -f "$dir/AGENTS.md" ]; then
        INSTRUCTION_FILE="AGENTS.md"
        break
    fi
    if [ -f "$dir/CLAUDE.md" ]; then
        INSTRUCTION_FILE="CLAUDE.md"
        break
    fi
    dir=$(dirname "$dir")
done

# -------------------------------------------------------- find the drafting tool
#
# The program installs one skill in the first block and the rest of the library
# in the last block, so this command must not measure the count against 22.
# It reports what is there, and it checks for the one skill the build block
# needs.

DRAFTER="not found"
for d in $GLOBAL_DIRS; do
    if [ -f "$d/create-a-new-ai-skill/SKILL.md" ]; then
        # Show the path from the home folder, so the line stays short enough to read.
        DRAFTER="~${d#$HOME}/create-a-new-ai-skill"
        break
    fi
done

# ---------------------------------------------------------------------- report

echo "Skills visible from here: $TOTAL"
echo "Instruction file: $INSTRUCTION_FILE"
echo ""
echo "  at the global level:  $GLOBAL_TOTAL"

# The breakdown exists because a learner may already have skills from their own
# earlier work. Without it, a number larger than expected has no explanation.
for d in $GLOBAL_DIRS; do
    n=$(list_skills_in "$d" | count_lines)
    printf '      %-28s %s\n' "~${d#$HOME}" "$n"
done

echo "  at the project level: $PROJECT_TOTAL"
if [ -n "$PROJECT_ROOT" ]; then
    echo "      from $PROJECT_ROOT"
fi
echo ""
echo "Drafting tool: $DRAFTER"
echo ""

# ------------------------------------------------------------------- diagnose

if [ "$GLOBAL_TOTAL" -eq 0 ]; then
    echo "Nothing is installed at the global level."
    echo "Copy the create-a-new-ai-skill folder into ~/.agents/skills, then run this again."
elif [ "$DRAFTER" = "not found" ]; then
    echo "You have $GLOBAL_TOTAL skill(s) at the global level, and create-a-new-ai-skill is"
    echo "not one of them. Copy that folder into ~/.agents/skills, then run this again."
else
    echo "The drafting tool is installed, and you have $GLOBAL_TOTAL skill(s) at the"
    echo "global level. A number above one means you had skills of your own already."
fi

exit 0
