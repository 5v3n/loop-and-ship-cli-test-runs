# Decisions

## 2026-12-20 · main as default branch, claude-code as working branch
- Who: Sven
- Decision: the repo's default branch is `main` and describes the repo; each test run works on its own working branch (`codex`, `claude-code`, more to come). The Claude Code run moves from `claude-code-main` to `claude-code`. Pull requests name their card with `Refs #NN`; the agent closes the card after the release.
- Why: one place that explains the repo, and one branch per run; GitHub closes issues automatically only on merges into the default branch.
- Status: in force

## 2026-12-20 · Set up Loop and Ship for the Claude Code run
- Who: Sven
- Decision: the run works on `claude-code-main`, cards are GitHub issues labeled `claude-code`, statuses are `status: <status>` labels, the product is a static site on GitHub Pages, WIP limit in delivery is 2 cards. All settings in `docs/loop-and-ship.md`.
- Why: compare Claude Code with Codex on the same workflow, without the runs getting in each other's way.
- Status: in force
