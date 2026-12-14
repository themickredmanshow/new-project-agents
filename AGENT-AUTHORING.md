# Authoring agents

This guide is for people writing a new agent with `create-project.sh --new-agent`, or editing one by hand. It is not an agent, so it is kept outside `agents/`, where every `.md` file is listed as a profile.

## What an agent is

An agent is a language model with instructions, tools, and a loop that runs until the job is done. In a project, the agent's file is copied into `AGENTS.md`, so the coding assistant follows it for every task. The file is the job description: the clearer it is, the less the assistant has to guess.

## Checklist

1. **One narrow job.** Write the job as an outcome in one sentence, for example "Build and test a REST API for orders." Start with one focused agent rather than one that does everything.
2. **Outcome first, conventions explicit.** Describe what the finished result looks like. Be prescriptive only about conventions that must hold, such as branch names, test-first workflow, and secrets handling.
3. **Only the tools it needs.** List the tools the job requires. Leave out tools the job does not use.
4. **Guardrails and stop conditions.** Say what is out of scope and when to stop and ask: deleting data, changing secrets, installing software, or changing machine settings.
5. **Short enough to read every time.** The file is loaded into the context of every session, so keep it concise and leave out anything the stack's instructions already cover.
6. **Keep the placeholders.** The six bracketed project-context lines in the template are filled in by `create-project.sh`. Do not rename or remove them.
7. **No secrets or personal data.** Do not include credentials, personal paths, or private URLs.

## Format

- File name: `agents/<id>-agent-template.md`, where `<id>` uses lowercase letters, numbers, and hyphens.
- Front matter: `title`, `description`, and `tags` (required).
- An H1 after the front matter.
- Stack agents (the id matches a folder in `resources/stacks/` of `new-project`) need that stack in the same change. The wizard refuses them otherwise.

## Testing

1. Run `zsh scripts/validate-agents.sh` in this repository.
2. Run `zsh create-project.sh --agents-source <this checkout> --profile <id> --dry-run` from `new-project` to see the files a project would get.
3. Create a throwaway project with `--app none` and read its `AGENTS.md`.

## Sources

The guidance above draws on four beginner tutorials about AI agents: freeCodeCamp's sales-enrichment agent video, Futurepedia's "From Zero to Your First AI Agent" video, Tech With Tim's "AI Agents Explained" video, and The Tech Girl's "Build Your First AI Agent in 10 Minutes" video. They are general-purpose, not coding-specific, so only their core principles are used here: an agent is a model plus tools in a loop, a single narrow job comes first, instructions matter more than tool count, describe the result, and add guardrails.
