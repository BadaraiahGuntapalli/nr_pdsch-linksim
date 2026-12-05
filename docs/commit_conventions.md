# Commit message conventions

This project uses **Conventional Commits**:

```
type(scope): description

Optional body: what changed and WHY (wrap at ~72 characters).

Optional footer: e.g. Refs: TS 38.212 §7.2.1
```

## Rules

- **Description:** lower case, imperative ("add", not "added" or "adds"), no full stop at the end, about 50 characters at most.
- **Blank line** between the summary line and the body.
- **Body:** explain *why*, not only *what*. The diff already shows what changed.
- **Spec references:** for PHY blocks, name the 3GPP clause, e.g. `(TS 38.212 §7.2.1)`.
- **One logical change per commit.** Don't mix a new block with an unrelated fix.

## Types

| Type | Use for | Example |
|---|---|---|
| `feat` | a new block, feature or capability | `feat(tx): add TB CRC attachment (TS 38.212 §7.2.1)` |
| `fix` | a bug fix | `fix(tx): correct E_r split in rate matching` |
| `test` | adding or changing tests only | `test(tx): add bit-exact check against nrDLSCH` |
| `docs` | README, spec mapping, comments only | `docs: add block-to-spec mapping table` |
| `refactor` | restructuring code without changing behaviour | `refactor(tx): split precoding out of RE mapping` |
| `perf` | making code faster without changing results | `perf(sim): use parfor over SNR points` |
| `style` | formatting or whitespace only, no logic change | `style(tx): align comments in scramble.m` |
| `build` | build and environment setup (paths, buildfile) | `build(setup): add setupPaths script for MATLAB path setup` |
| `chore` | maintenance that isn't code (gitignore, file moves) | `chore: add .gitignore for results and autosave files` |
| `revert` | undoing an earlier commit | `revert: revert "feat(tx): add PT-RS mapping"` |

## Scopes (match the folder structure)

| Scope | Covers |
|---|---|
| `setup` | `setupPaths.m`, project setup |
| `config` | `config/defaultConfig.m`, `config/scenarios/` |
| `tx` | `src/+nrsim/+tx/` (transmitter blocks) |
| `rx` | `src/+nrsim/+rx/` (receiver blocks) |
| `chan` | `src/+nrsim/+chan/` (channel, AWGN, impairments) |
| `harq` | `src/+nrsim/+harq/` |
| `util` | `src/+nrsim/+util/` |
| `sim` | `sim/` (entry-point scripts) |
| `tests` | test infrastructure (use type `test` for test content) |
| `docs` | documentation files |

Leaving out the scope is fine when a change touches the whole project, e.g. `docs: update README milestones`.

## Full examples

**Short (one line):**
```
git commit -m "feat(tx): add QAM modulation mapper (TS 38.211 §7.3.1.2)"
```

**With a body (one `-m` per paragraph):**
```
git commit -m "feat(tx): add LDPC rate matching per code block" -m "Compute E_r per TS 38.212 §5.4.2.1 and call nrRateMatchLDPC on each code block separately, so code block concatenation stays a separate block."
```

**Breaking change** (an interface other files depend on changed; add `!`):
```
feat(config)!: rename cfg.dlsch.Rate to cfg.dlsch.TargetCodeRate
```

## Useful git commands

| Command | What it does |
|---|---|
| `git status` | show changed and untracked files |
| `git add <file>` | stage a file for the next commit |
| `git commit -m "..."` | commit staged files |
| `git commit --amend` | fix the last commit message (only before pushing) |
| `git log --oneline` | compact history, one line per commit |
| `git diff` | show unstaged changes |
