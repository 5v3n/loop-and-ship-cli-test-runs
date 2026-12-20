# Decisions

## 2026-12-20 · Set up the Codex run
- Who: Sven
- Decision: Use `main` as the repo default branch and `codex` as the Codex run branch. Codex cards are GitHub issues labeled `codex`, ordered by issue number, with a separate team-decision issue and memory in `docs/memory/`. There is no separate story map, staging or deployment for this run. Use the Loop and Ship default workflow where no run-specific choice was made; merge card pull requests into `codex` after Sven's go. Keep issue/code language English and agent chat German.
- Why: finish the Codex setup while keeping this test run separate from Claude Code.
- Status: in force
