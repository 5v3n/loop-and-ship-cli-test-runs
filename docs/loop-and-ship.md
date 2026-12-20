# Loop and Ship: Loop and Ship CLI Test Runs (Codex)

Settings for the Codex test run in this repo. The repo default branch is `main`; Codex works on `codex`. Settings for other coding agents belong to their own work branches. No secrets in this file.

## People

| Role | Who |
|---|---|
| Starts each step | Sven |
| Product owner accountability (priority, impact) | Sven; decides alone |
| Approves designs | Sven; no design step is currently planned for this CLI test repo |
| Approves specs | Sven |
| Accepts on staging | Sven; there is no staging environment, so review is local/on the pull request |
| Gives the go to merge and release | Sven, for each pull request |
| Merges and releases after the go | the agent |
| Merge to staging | not applicable; no staging environment |
| Standing go: spec | no standing go; start a spec when the person asks for the card |
| Standing go: implement | after the spec is approved |
| Technical cards without spec review | no |
| Unaccepted cards on staging, max | not applicable; no staging environment |
| WIP limit in refinement | none |
| WIP limit in delivery | none set |
| Agents or chats | one Codex session per run |
| Sets release tags | none; this documentation test run does not create releases or tags |

Address line in posts: `(Sven)`. Agent messages start with `[Codex]`.

## Story map

There is no separate visual story map. GitHub Issues with the `codex` label are the cards.

| | |
|---|---|
| Tool | GitHub Issues (`codex` label) |
| Board | none |
| Frame | none |
| Bands (slices) | none |
| Columns (steps) | none; non-functional column: none |
| Card title | `NN - Short title` |
| Card number | GitHub Issue number |
| Order of work | Issue number, lowest first, until a separate map is agreed |
| Colors | live `#8fd14f`, in progress `#ff8c00`, open `#c4c4c4`, open question pink |
| Layout notes | none |

## Tracker

| | |
|---|---|
| Tool | GitHub Issues |
| Team / project | `5v3n/loop-and-ship-cli-test-runs`; only issues labeled `codex` belong to this run |
| Issue key in commits | GitHub issue `#NN`; PRs refer to their card with `Refs #NN` |
| Labels | run: `codex`; non-functional: `non-functional`; open question: `question`; bug: `bug` |
| Statuses | detailed Loop and Ship statuses below, stored as `status: <status>` labels on open issues; exactly one status label per issue. Closed issues are Done or Canceled. |

| Status | Status category | Kanban term | Queue / activity |
|---|---|---|---|
| Backlog | captured | first status | queue |
| Ready for Refinement | in discovery | | queue |
| In Refinement | in discovery | | activity |
| Ready for Delivery | ready for delivery | input queue | queue |
| In Specification | in delivery | commitment point | activity |
| Ready for Spec Review | in delivery | | queue |
| In Spec Review | in delivery | | activity |
| Ready for Development | in delivery | | queue |
| In Development | in delivery | | activity |
| Ready for Review | in review | Ready for Review | queue |
| In Review | in review | | activity |
| Ready for Release | in review | | queue |
| In Release | in review | | activity |
| Done (closed as completed) | done | delivery point | |
| Canceled (closed as not planned) | canceled | discard / abort | |

GitHub's built-in issue status is separate from the `status: ...` label and is not the detailed workflow source for this run.

## Chat

| | |
|---|---|
| Tool | GitHub issue comments |
| Channels | refinement, specs, review and release: the card's issue; team decisions: issue [Team decisions (Codex)](https://github.com/5v3n/loop-and-ship-cli-test-runs/issues/22) |
| Thread rule | The issue is the card's one post; everything else goes into its comments |
| Thread reply opener | `_The gist:_` |

## Code and environments

| | |
|---|---|
| Repo | `5v3n/loop-and-ship-cli-test-runs` |
| Stack skills | `loop-and-ship:rspec` |
| Default branch | `main` |
| Run branch | `codex`, based on `main` |
| Branch per card | `feature/NN-short-name` from `codex` |
| Merge style | merge commit |
| Staging | none; inspect locally and in the pull request |
| Production | none for this CLI test run |
| Release | card by card; after Sven's go, merging the card PR into `codex` releases that run's repo changes |
| Release extras | none |
| Tags | none |
| Agents | the active Codex session |
| Link back | yes; README ends with `Built with [Loop and Ship](https://loopandship.com).` |

## Team memory

| | |
|---|---|
| Location | `docs/memory/` on branch `codex` |
| Files | `context.md`, `decisions.md`, `open-questions.md` |
| Lock file | `docs/memory/.lock` |
| Decisions channel | [Team decisions (Codex)](https://github.com/5v3n/loop-and-ship-cli-test-runs/issues/22) |

## Chat start

Every chat runs the `ground-rules` chat start before its first answer. Work on branch `codex`, not the default branch `main`; only read or change issues labeled `codex`. Before every issue read or update, check that it has the `codex` label. Issues labeled `claude-code` belong to the separate Claude Code run and must not be changed.

## Language

- Issues, card posts and specs: English.
- Code and commit messages: English.
- Chat with the agent: German.

## Project rules

- `main` is the default branch and describes the repo. Codex, Claude Code and future agents each work on a separate run branch based on `main`.
- Codex card branches are based on `codex`; their pull requests target `codex`, not `main` or another run's branch.
- A change to `main` itself, such as the top-level README, uses a separate pull request against `main` and names its own card.
- Always check an issue's run label before reading or changing it. Work on `codex` issues only; never change issues labeled `claude-code`.
- Use Loop and Ship's detailed default status flow with one `status: ...` label on each open Codex card.
