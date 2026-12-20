# Loop and Ship CLI Test Runs

This repo tests the [Loop and Ship](https://loopandship.com) workflow with different coding agents. Each agent runs the same workflow on its own working branch, so the runs can be compared side by side: how the agent sets up a product, refines GitHub issues into cards, writes failing specs first, implements them, opens pull requests and releases with a person in the loop.

## Runs

| Run | Working branch | Cards | Result | Documentation |
|---|---|---|---|---|
| Codex | [`codex`](https://github.com/5v3n/loop-and-ship-cli-test-runs/tree/codex) | issues of the Codex run | works | [`docs/cli/codex.md`](https://github.com/5v3n/loop-and-ship-cli-test-runs/blob/codex/docs/cli/codex.md) |
| Claude Code | [`claude-code`](https://github.com/5v3n/loop-and-ship-cli-test-runs/tree/claude-code) | issues with the label `claude-code` | works | [`docs/cli/claude-code.md`](https://github.com/5v3n/loop-and-ship-cli-test-runs/blob/claude-code/docs/cli/claude-code.md) |

The main question: does Loop and Ship run in coding CLIs other than Claude Code? Claude Code is used to develop Loop and Ship and is the reference; the other CLIs should work through the open skill and plugin standard it uses. Each run installs the plugin, documents the installation on its working branch under `docs/cli/<cli>.md`, and fills its own row: the result is works, works with limits or does not work (card 5, Install and document Loop and Ship in a coding CLI).

A new run gets its own working branch next to `main`, named after the agent, with its own `docs/loop-and-ship.md`, README and team memory.

## How the branches work

- `main` is the default branch. It holds only this description of the repo; no run works on it.
- Each run's working branch is that run's `main`: its settings live there, card branches start from it and pull requests go back into it.
- The runs share the repo's issues; labels and each run's settings say which issues belong to which run. A run never changes another run's issues, branches or pull requests.
- GitHub closes issues automatically only on merges into `main`, so cards are closed by the run after their release.

## Test another agent

Any coding agent that can install skills can get a run of its own:

1. Install Loop and Ship for the agent (the skills CLI covers most of them: `npx skills add 5v3n/loop-and-ship`).
2. Make a working branch next to `main`, named after the agent, and a label of the same name.
3. Copy card 5 (Install and document Loop and Ship in a coding CLI) as an issue with that label, and let the agent set up its run on its branch and work the card.
4. Add the agent's row to the table above, through a pull request into `main` that changes only that row.

A run never changes another run's issues, branches or pull requests.

## Where to look

For a run's settings, roles, statuses and hosting, open its working branch and read its README and `docs/loop-and-ship.md`.

## Contribute

To test Loop and Ship with another CLI:

1. Create a working branch next to `main`, named after the CLI (e.g. `gemini`), and a label with the same name for its issues and pull requests.
2. Install the Loop and Ship plugin in that CLI (marketplace `5v3n/loop-and-ship`, plugin `loop-and-ship@loop-and-ship`) and run `/loop-and-ship:setup` on the working branch.
3. Create the CLI's card from the template below, with the CLI's label.
4. Add a row for the CLI to the runs table above; the card fills in its result and documentation.

Card template (replace `<CLI>` with the CLI's name and `<cli>` with its working branch):

```markdown
Title: NN - Install and document Loop and Ship in <CLI>

The <CLI> run shows whether the Loop and Ship plugin installs and runs in <CLI>, and documents how.

## User story
As the maker of Loop and Ship, I want to know whether the plugin runs in <CLI>, so that teams using <CLI> can rely on it through the open skill and plugin standard it uses.

## Acceptance criterion
- The Loop and Ship plugin is installed in <CLI> for this repo.
- The branch `<cli>` documents the installation in `docs/cli/<cli>.md`: how it was installed, which plugin version, which CLI version, what was checked to work, and the result (works / works with limits / does not work).
- The README on `main` has a row for <CLI> with its working branch, the result and a link to that documentation; the other rows stay as they are.

## Origin
Template from the "Contribute" section of the README on `main`.
```

Built with [Loop and Ship](https://loopandship.com).
