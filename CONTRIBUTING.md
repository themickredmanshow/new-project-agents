# Contributing

Thanks for helping improve these project templates. By contributing, you agree that your contribution is licensed under the [MIT License](LICENSE).

## Contributing an agent

Agents are the instruction files that `create-project.sh` (in [new-project](https://github.com/themickredmanshow/new-project)) copies to `AGENTS.md` in new projects. Each agent is a single Markdown file in `agents/`.

### File format

1. **Name the file** `<id>-agent-template.md`. The `<id>` is lowercase letters, numbers, and hyphens, for example `static-agent-template.md`.
2. **Add front matter** at the top of the file:

   ```yaml
   ---
   title: Static Site
   description: Starter instructions for a static HTML, CSS, and JavaScript site. Customize the context before use.
   tags: [web, static]
   ---
   ```

   - `title` is the label shown in the `create-project.sh` menu.
   - `description` is a one-line summary shown under the highlighted item.
   - `tags` is required. It is reserved for future search.
3. **Add an H1** after the front matter, for example `# Static Project Agent Template`.
4. **Keep the Project context placeholders.** `create-project.sh` replaces these bracketed lines with the user's answers and the stack's details. Do not rename or remove them:
   - `[Human-readable name for the project.]`
   - `[Describe what this project does.]`
   - `[Describe the stack.]`
   - `[List setup, test, lint, and build commands.]`
   - `[Describe the starter files, entry points, and any known architecture.]`
   - `[List project-specific requirements.]`

### Stack agents

A stack agent needs stack-specific files. For example, `static-agent-template.md` uses the `static` stack. Stack folders live in the new-project repository, so a stack agent can only be added together with its stack there. Agents without a stack (like `basic` and `pro`) use the blank stack.

### Content guidelines

- Write instructions for an AI coding agent. Be specific and avoid instructions that are not needed for the stack.
- Do not include secrets, credentials, personal paths, or private URLs.
- Do not ask the agent to run commands that install software or change machine settings without the user's approval.
- Keep the shared workflow guidance consistent with the existing agents unless the stack needs something different.

### Testing your agent

Check the format from this repository's root:

```sh
zsh scripts/validate-agents.sh
```

Then check that the generator builds a project from it. Clone [new-project](https://github.com/themickredmanshow/new-project) and run this from its root, replacing `<id>` with your agent's ID without `-agent-template` and `<path>` with this repository's path:

```sh
zsh create-project.sh --agents-source <path> --dry-run --profile <id> --name test --title Test --purpose Testing --app none
```

To create a real project, run the same command without `--dry-run` in a temporary folder outside the repository, then check that `AGENTS.md` has your title and no unfilled placeholders.

### Pull requests

- Keep each pull request to one agent or one fix.
- Describe the intended use and the stack it targets.
- Maintainers review every agent before merging, because the file is followed by AI coding tools.
