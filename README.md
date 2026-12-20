# Loop and Ship CLI Test Runs

This repo tests the [Loop and Ship](https://loopandship.com) workflow with different coding agents. Each agent runs the same workflow on its own working branch, so the runs can be compared side by side: how the agent sets up a product, refines GitHub issues into cards, writes failing specs first, implements them, opens pull requests and releases with a person in the loop.

## Runs

| Run | Working branch | Cards | Result | Documentation |
|---|---|---|---|---|
| Codex | [`codex`](https://github.com/5v3n/loop-and-ship-cli-test-runs/tree/codex) | issues of the Codex run | not checked yet | |
| Claude Code | [`claude-code`](https://github.com/5v3n/loop-and-ship-cli-test-runs/tree/claude-code) | issues with the label `claude-code` | works | [`docs/cli/claude-code.md`](https://github.com/5v3n/loop-and-ship-cli-test-runs/blob/claude-code/docs/cli/claude-code.md) |

The main question: does Loop and Ship run in coding CLIs other than Claude Code? Claude Code is used to develop Loop and Ship and is the reference; the other CLIs should work through the open skill and plugin standard it uses. Each run installs the plugin, documents the installation on its working branch under `docs/cli/<cli>.md`, and fills its own row: the result is works, works with limits or does not work (card 5, Install and document Loop and Ship in a coding CLI).

A new run gets its own working branch next to `main`, named after the agent, with its own `docs/loop-and-ship.md`, README and team memory.

## How the branches work

- `main` is the default branch. It holds only this description of the repo; no run works on it.
- Each run's working branch is that run's `main`: its settings live there, card branches start from it and pull requests go back into it.
- The runs share the repo's issues; labels and each run's settings say which issues belong to which run. A run never changes another run's issues, branches or pull requests.
- GitHub closes issues automatically only on merges into `main`, so cards are closed by the run after their release.

## Where to look

For a run's settings, roles, statuses and hosting, open its working branch and read its README and `docs/loop-and-ship.md`.

Built with [Loop and Ship](https://loopandship.com).
