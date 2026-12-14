# Contributing

Thanks for helping improve these project templates. By contributing, you agree that your contribution is licensed under the [MIT License](LICENSE).

## Contributing an agent

Agents are the instruction files which can be used in new or existing projects. Each agent is a single Markdown file in `agents/`.

To write one interactively, run `zsh create-project.sh --new-agent --agents-source <path to this checkout>` from the new-project repository. The wizard writes the file and runs the validator below; it does not commit. For guidance on writing an agent, see [AGENT-AUTHORING.md](AGENT-AUTHORING.md).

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

### Pull requests

- Keep each pull request to one agent or one fix.
- Describe the intended use and the stack it targets.
- Maintainers review every agent before merging, because the file is followed by AI coding tools.
