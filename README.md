# Loop and Ship CLI Test Runs: Claude Code

This branch holds the Claude Code test run of the Loop and Ship workflow. It checks how Claude Code takes cards from refinement to live: GitHub Issues as cards, issue threads for refinement and approvals, test-first specs, pull requests and a release on GitHub Pages.

The repo holds two runs side by side, and they do not touch each other:

| Run | Base branch | Cards |
|---|---|---|
| Codex | `codex` (the repo's default branch) | issues without the label `claude-code` |
| Claude Code | `claude-code-main` | issues with the label `claude-code` |

The source of truth for every setting is [`docs/loop-and-ship.md`](docs/loop-and-ship.md). This README sums it up; where the two differ, that file wins.

## Branches

- `claude-code-main` is the base of this run: what is merged here is released.
- Each card gets its own branch `feature/NN-short-name` from `claude-code-main`, and its pull request goes back into `claude-code-main` (merge commit, never squash, so the spec commit stays visible before the implementation commit).
- Released commits get the tag `card-NN`.
- `claude-code` only holds the commit that enables the plugin; `chore/setup` held the setup.

## Cards and statuses

- A card is a GitHub issue with the label `claude-code`, titled `NN - Short title`, where `NN` is the issue number.
- Its body starts with one plain sentence, then the user story, the acceptance criterion, open questions and where it came from.
- The issue is the card's one post; refinement, spec, review and release happen in its comments. Agent comments start with `[Claude via Claude Code]` and `_The gist:_`.
- Other labels: `question` for an open question, `non-functional`, `bug`.
- The status is a label `status: <status>`, one at a time on an open issue. Done means closed as completed, canceled means closed as not planned.

| Stage | Statuses |
|---|---|
| Discovery | Backlog, Ready for Refinement, In Refinement |
| Input queue | Ready for Delivery |
| Delivery (from the commitment point) | In Specification, Ready for Spec Review, In Spec Review, Ready for Development, In Development |
| Review and release | Ready for Review, In Review, Ready for Release, In Release |
| Finished | closed |

At most 2 cards are in delivery at a time. There is no story map yet; until there is one, cards are worked on by issue number, lowest first.

## Roles and gos

Sven holds every role: starts each step, approves designs and specs, accepts, and gives the go to merge and release. Claude merges, releases and tags, but only after that go. A step never starts the next one by itself; the one standing go is that implementation may start once Sven has approved the spec.

Cards users see get a design draft as a Design artifact in claude.ai, approved before the spec.

## Hosting

The product is a static site (HTML, CSS and scripts without a build step) on GitHub Pages, published from `claude-code-main`. There is no staging: a change is looked at locally before the merge, and the merge is the release. Pages is not switched on yet.

## Team memory

Shared memory across chats lives in [`docs/memory/`](docs/memory/): `context.md` (the current state), `decisions.md` (what was decided, newest first) and `open-questions.md`. Writes take the lock file `docs/memory/.lock`. Open team decisions go to the pinned issue "Team decisions (Claude Code)" (#4).

## Language

Cards, posts, specs, code and commits are in English; the chat with Claude is in German.

## Working in a chat

Claude Code reads `CLAUDE.md`, which points to `docs/loop-and-ship.md`. A chat about this run works on `claude-code-main` and on issues labeled `claude-code` only. Steps are started with the skills `/loop-and-ship:to-card`, `/loop-and-ship:to-spec`, `/loop-and-ship:implement`, `/loop-and-ship:release` and `/loop-and-ship:ask`.

Built with [Loop and Ship](https://loopandship.com).
