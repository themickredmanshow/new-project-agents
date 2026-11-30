#!/bin/zsh
# Validates every agent in agents/: file name, front matter, H1, and placeholders.
# The full build check (stack folders and a real project build) runs in the
# new-project repository, which holds the generator and stacks.
# Usage: zsh scripts/validate-agents.sh   (exit status 1 when any agent fails)

emulate -L zsh
set -uo pipefail

repo_root=${${(%):-%x}:A:h:h}
agents_dir="$repo_root/agents"
placeholders=(
    '[Human-readable name for the project.]'
    '[Describe what this project does.]'
    '[Describe the stack.]'
    '[List setup, test, lint, and build commands.]'
    '[Describe the starter files, entry points, and any known architecture.]'
    '[List project-specific requirements.]'
)

failures=0
fail() {
    print -u2 -r -- "  FAIL: $1"
    failures=$((failures + 1))
}

# Prints the front matter block (between the first two --- lines) of $1.
front_matter() {
    awk 'NR == 1 && $0 != "---" { exit } NR > 1 && $0 == "---" { exit } NR > 1 { print }' "$1"
}

check_agent() {
    local file=$1 name fm
    name=${file:t}

    if [[ ! $name =~ '^[a-z0-9]+(-[a-z0-9]+)*-agent-template\.md$' ]]; then
        fail "file name must be <id>-agent-template.md with lowercase letters, numbers, and hyphens"
        return
    fi

    if [[ "$(head -n 1 "$file")" != --- ]]; then
        fail "front matter must start on the first line with ---"
        return
    fi
    if ! awk 'NR > 1 && $0 == "---" { found = 1; exit } END { exit !found }' "$file"; then
        fail "front matter is not closed with ---"
        return
    fi

    fm=$(front_matter "$file")
    for key in title description tags; do
        if ! print -r -- "$fm" | grep -q "^$key:[[:space:]]*[^[:space:]]"; then
            fail "front matter is missing a non-empty '$key'"
        fi
    done

    if ! grep -q '^# ' "$file"; then
        fail "file needs an H1 title after the front matter"
    fi

    for placeholder in "${placeholders[@]}"; do
        if ! grep -qF -- "$placeholder" "$file"; then
            fail "missing placeholder $placeholder (create-project.sh fills these in)"
        fi
    done
}

agent_files=("$agents_dir"/*.md(N))
if (( ${#agent_files} == 0 )); then
    print -u2 "No agent files found in $agents_dir"
    exit 1
fi

for file in "${agent_files[@]}"; do
    print -r -- "Checking ${file:t}"
    before=$failures
    check_agent "$file"
    (( failures == before )) && print -r -- "  ok"
done

if (( failures > 0 )); then
    print -u2 "$failures problem(s) found."
    exit 1
fi
print -r -- "All ${#agent_files} agents passed."
