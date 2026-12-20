# Loop and Ship in Claude Code

How Loop and Ship was installed and checked in Claude Code for this repo (card 5, Install and document Loop and Ship in a coding CLI). Claude Code is used to develop Loop and Ship and is the reference the other CLIs are compared with.

## Installation

Installed on 2026-12-20 from the Loop and Ship marketplace, with project scope, so it is enabled for everyone who opens this repo in Claude Code:

```
claude plugin marketplace add 5v3n/loop-and-ship   # once per machine; was already there
claude plugin marketplace update loop-and-ship
claude plugin install loop-and-ship@loop-and-ship --scope project
```

The install writes `.claude/settings.json`:

```json
{
  "enabledPlugins": {
    "loop-and-ship@loop-and-ship": true
  }
}
```

Inside a running session the same works with `/plugin install loop-and-ship@loop-and-ship`. A session that was already running picks the plugin up only after `/reload-plugins` or a restart.

## Versions

- Loop and Ship 0.23.0
- Claude Code 2.1.331 on macOS (Darwin 25.6.0)

## Checked

Each step below ran in Claude Code on this repo, with its results on GitHub:

| Skill | What ran | Result |
|---|---|---|
| `loop-and-ship:setup` | write access check, questions in batches, `docs/loop-and-ship.md`, `CLAUDE.md`, team memory, setup pull request | #3 (setup) merged |
| `loop-and-ship:ground-rules` | sender line, one post per card, no pull request without its card | followed in every issue thread |
| `loop-and-ship:to-card` | cards from the chat, status labels, refinement questions in the thread, refining an existing card | 5, 6, 8 |
| `loop-and-ship:to-spec` | commitment point, red spec, spec for approval in the thread | the spec of card 5 |
| `loop-and-ship:story-first` | spec commit before implementation commit, counter-check | card 5 |
| `loop-and-ship:implement` | green, pull request, Ready for Review | card 5 |
| Release (by hand, `release` rules) | merge after the go, tag `card-NN`, close the card | 6 (README), 8 (working branch) |

Found along the way:

- A copy of the plugin synced from claude.ai (`loop-and-ship@synced`) is skipped once the project install is there; the local install takes precedence by name. Both were 0.23.0, so nothing changed.
- Right after the install, the running session still listed the skills under their old names (`digital-product-factory:*`) and could not load `loop-and-ship:*` until `/reload-plugins`.
- GitHub closes issues on `Closes #NN` only for merges into the default branch; this run therefore uses `Refs #NN` and closes cards itself (settings in `docs/loop-and-ship.md`).

Not checked yet: `release` with a staging environment, `flow-dashboard`, `ask`, `team-memory` with the lock file, `kaizen`, the design step, GitHub Pages hosting.

## Result

works: the plugin installs with one command, and every skill that ran did what it describes. The two hitches above are about the CLI's plugin loading and GitHub, not about Loop and Ship.
