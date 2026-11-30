# new-project-agents

Instruction profiles ("agents") for [new-project](https://github.com/themickredmanshow/new-project). `create-project.sh` reads them from the `agents/` folder.

## Use

    ./create-project.sh --agents-source https://github.com/themickredmanshow/new-project-agents.git

A local checkout also works (`--agents-source ../new-project-agents`). Git URLs are cached under `~/.cache/new-project/agents` and updated on each run.

## Add an agent

1. Add `agents/<name>-agent-template.md`. Names are lowercase letters, numbers, and hyphens.
2. Start with front matter containing `title` and `description`; the menu shows both.
3. Keep the body to project-independent instructions with placeholders for project context, following the existing files.
4. Stack agents (`php`, `nodejs`, `python`, `static`, `laravel`, `moodle`) must use a stack name that exists in new-project's `resources/stacks/`.
5. Open a pull request. Do not commit project-specific data, secrets, or personal details.
