# Loop and Ship in Codex

How Loop and Ship was installed and checked in Codex for this repo (card 13, Install and document Loop and Ship in Codex).

## Installation

The Loop and Ship skills are installed globally for Codex from `5v3n/loop-and-ship`. The source was already in the npm/npx cache; the cached `skills` CLI was invoked with:

```sh
skills add 5v3n/loop-and-ship --global --agent codex --yes
```

The equivalent repeatable command is:

```sh
npx skills add 5v3n/loop-and-ship --global --agent codex --yes
```

The global install is recorded in `~/.agents/.skill-lock.json`. The installed files live under `~/.agents/skills/` and are available across Codex repos.

## Versions

- Loop and Ship 0.23.0, source commit `00970a58db3b4c28a9a71d7261b9fbc4ea6b64c1`
- Codex CLI 0.179.0 on macOS

## Checked

| Check | Result |
|---|---|
| `skills list -g` | Lists 16 Loop and Ship skills for Codex. |
| Current Codex session | Loaded and used `setup`, `to-card`, `ground-rules`, and issue-thread workflows while setting up this repo. |
| Fresh Codex session | Lists the same 16 skills. Ran the `ground-rules` chat-start workflow, which read `docs/loop-and-ship.md` and the full Issue #13 thread. It completed and identified setup gaps: the team-memory location and many other settings are still TODO. |

## Result

works with limits: all 16 installed skills were available in a fresh Codex session, and the `ground-rules` workflow completed. The workflow found that the settings file is present but the team-memory location and many other settings are still TODO.
