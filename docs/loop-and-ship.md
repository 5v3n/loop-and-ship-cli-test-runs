# Loop and Ship: Loop and Ship CLI Test Runs (Claude Code)

Configuration for the `loop-and-ship` skills in this repo, for the Claude Code test run on its working branch `claude-code`. The repo's default branch is `main`; each run has its own working branch next to it (e.g. `codex`) with its own settings. Written by `/loop-and-ship:setup`; edit by hand or run it again. No secrets in this file.

## People

| Role | Who |
|---|---|
| Starts each step | Sven |
| Product owner accountability (priority, impact) | Sven; decides alone |
| Approves designs | Sven |
| Approves specs | Sven |
| Accepts on staging | Sven |
| Gives the go to merge and release | Sven (standing gos below take precedence for their step) |
| Merges and releases after the go | the agent |
| Merge to staging | on green CI once there is a staging; until then there is none, and the merge to `claude-code` is the release and waits for Sven's go |
| Standing go: spec | after a go |
| Standing go: implement | after the spec approval |
| Technical cards without spec review | no |
| Unaccepted cards on staging, max | 1 |
| WIP limit in refinement | none |
| WIP limit in delivery | 2 cards |
| Agents or chats | one chat (Claude Code CLI) |
| Sets release tags | the agent |

Address line in posts: `(Sven)`. Agent messages start with `[Claude via Claude Code]`.

## Design

Cards users see get a design draft, approved before the spec (`to-card`, "Design").

| | |
|---|---|
| Canvas | Design artifact in claude.ai |
| Design skill | artifact-design |

## Story map

| | |
|---|---|
| Tool | none yet: the GitHub issues with the label `claude-code` are the cards |
| Board | TODO |
| Frame | TODO |
| Bands (slices) | TODO |
| Columns (steps) | TODO; non-functional column: TODO |
| Card title | `NN - Short title` |
| Card number | GitHub issue number |
| Order of work | Slices top to bottom, within a slice columns left to right, within a column from the top; until there is a map: issue number, lowest first |
| Colors | live `#8fd14f`, in progress `#ff8c00`, open `#c4c4c4`, open question pink |
| Layout notes | TODO |

## Tracker

| | |
|---|---|
| Tool | GitHub Issues |
| Team / project | `5v3n/loop-and-ship-cli-test-runs`, only issues with the label `claude-code` (the Codex run shares the repo; issues without that label belong to it and are not touched) |
| Issue key in commits | `#NN`; pull requests name their card with `Refs #NN`, not `Closes #NN`: GitHub only closes issues on merges into `main`, so the agent closes the card itself after the release |
| Labels | run: `claude-code` (on every card and every pull request of this run); non-functional: `non-functional`; open question: `question`; bug: `bug` |
| Statuses | the status table below, as labels `status: <status>` on open issues; one status label per issue at a time. Done and Canceled are the closed state, no label |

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

## Flow dashboard

Read by `/flow-dashboard`.

| | |
|---|---|
| Dashboard | TODO (link once `/flow-dashboard` has built it); seen by the team |
| Commitment point changes | none |
| Renamed statuses | none |
| Bands first | none yet (no story map); last: none |
| Headline | cards of the Claude Code run delivered |
| Cumulative flow interval | 1 hour |
| Unit | minutes |
| Percentile lines | 50 and 85 % of the delivery times of done cards |
| History reliable since | 2026-12-20 |
| Refresh | when a person asks |

## Chat

| | |
|---|---|
| Tool | GitHub issue comments |
| Channels | refinement, specs, review, release: the card's issue; team decisions: pinned issue "Team decisions (Claude Code)" with the label `claude-code` |
| Thread rule | The issue is the card's one post; everything else goes into its comments |
| Thread reply opener | `_The gist:_` |

## Code and environments

| | |
|---|---|
| Repo | `5v3n/loop-and-ship-cli-test-runs` |
| Stack skills | loop-and-ship:github-pages-hosting (static site: HTML, CSS and scripts without a build step) |
| Branch per card | `feature/NN-short-name` from `claude-code` |
| Merge style | merge commit |
| Staging | none: a change is looked at locally before the merge (see `github-pages-hosting`) |
| Production | branch `claude-code` on GitHub Pages, URL TODO (Pages not switched on yet) |
| Release | card by card: the merge of the card's pull request to `claude-code` is the release |
| Release extras | none |
| Tags | `card-NN` on the released commit |
| Agents | none |
| Link back | yes |

## Team memory

| | |
|---|---|
| Location | `docs/memory/` on branch `claude-code` |
| Files | `context.md`, `decisions.md`, `open-questions.md` |
| Lock file | `docs/memory/.lock` |
| Decisions channel | pinned issue "Team decisions (Claude Code)" |

## Chat start

Every chat takes the chat start in `ground-rules` before its first answer. Product additions: work on branch `claude-code` (not the default branch `main`), and only on issues with the label `claude-code`.

## Language

Cards, posts and specs in English. Code and commit messages in English. The chat with the agent in German.

## Project rules

- `main` is the default branch and describes the repo; each test run works on its own working branch (Codex on `codex`, Claude Code on `claude-code`). Never change, comment on or relabel issues, branches or pull requests of the Codex run.
- Pull requests of this run target `claude-code`, never `main` or another run's branch. A change to `main` itself (e.g. its README) goes into a pull request of its own against `main`, still under its card.
