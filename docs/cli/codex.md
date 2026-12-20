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
| Fresh Codex session | Not checked. |

## Result

works with limits: the skills are installed for Codex and were available in the session that ran the setup and card workflows. A fresh Codex session was not launched to verify reload behaviour.
