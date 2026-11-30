# new-project-agents

Instruction profiles ("agents") for [new-project](https://github.com/themickredmanshow/new-project). `create-project.sh` reads them from the `agents/` folder.

## Use

```sh
zsh create-project.sh --agents-source https://github.com/themickredmanshow/new-project-agents.git
```

A local checkout also works: `--agents-source ../new-project-agents`. Git URLs are cached under `~/.cache/new-project/agents` and updated on each run.

## Contribute

See [CONTRIBUTING.md](CONTRIBUTING.md) for the file format, placeholders, and testing steps. Run `zsh scripts/validate-agents.sh` before opening a pull request.
