# Commands

## `mix relex`

Lists all available Relex commands.

## `mix relex.patch`

Bumps the **patch** version and creates a release. Use for backward-compatible bug fixes.

```bash
mix relex.patch              # 1.0.8 -> 1.0.9
mix relex.patch --dry-run    # preview changes
mix relex.patch --no-tag     # skip git tag
```

On a development branch, this increments the pre-release counter:

```bash
# on develop: 1.2.0-dev.1 -> 1.2.0-dev.2
mix relex.patch
```

## `mix relex.minor`

Bumps the **minor** version and creates a release. Use when adding new features or deprecating functionality in a backward-compatible way.

```bash
mix relex.minor              # 1.0.8 -> 1.1.0
mix relex.minor --pre rc     # 1.0.8 -> 1.1.0-rc.1
mix relex.minor --dry-run    # preview changes
```

## `mix relex.major`

Bumps the **major** version and creates a release. Use when introducing breaking changes.

```bash
mix relex.major              # 1.0.8 -> 2.0.0
mix relex.major --pre rc     # 1.0.8 -> 2.0.0-rc.1
mix relex.major --dry-run    # preview changes
```

## `mix relex.merge`

Promotes a pre-release version to stable after merging a development branch into `main`/`master`.

```bash
mix relex.merge              # 1.5.1-dev.3 -> 1.5.1
mix relex.merge minor        # 1.5.1-dev.3 -> 1.6.0
mix relex.merge major        # 1.5.1-dev.3 -> 2.0.0
mix relex.merge --dry-run    # preview changes
mix relex.merge --no-tag     # promote without tagging
```

Without arguments, strips the pre-release suffix. Pass `patch`, `minor`, or `major` to bump higher.

Must be run from `main` or `master`. If you try to release on a stable branch while the version has a pre-release suffix, the patch/minor/major tasks will detect this and suggest using `merge` instead.

## `mix relex.rollback`

Undoes the last release by deleting its tag and resetting the commit.

```bash
mix relex.rollback           # soft reset (keep changes staged)
mix relex.rollback --hard    # discard all release changes
mix relex.rollback --dry-run # preview rollback
```

Requires the latest commit to be a release commit (`release: vX.Y.Z`).

**Soft (default):** resets the commit and restores `mix.exs` and `CHANGELOG.md` to the pre-release state. Your working directory is clean afterward.

**Hard (`--hard`):** discards all release changes entirely, equivalent to `git reset --hard`.

## `mix relex.amend`

Folds current changes into the last release commit and re-tags.

```bash
mix relex.amend              # fold changes into release commit
mix relex.amend --dry-run    # preview amend
```

Useful for fixing a typo or adding a missing file right after releasing. Requires the latest commit to be a release commit and the working tree to have uncommitted changes.

If you had already pushed, you'll need to force-push afterward:

```bash
git push origin main --force-with-lease --tags
```

## `mix relex.init`

Scaffolds Relex in a new project.

```bash
mix relex.init               # create CHANGELOG.md and .relex.exs
mix relex.init --ai-cmd gemini  # with AI CLI preset
```

Creates `CHANGELOG.md` and `.relex.exs` if they don't already exist. Safe to run multiple times — it skips files that are already present.

## Options summary

| Option         | Applies to                    | Description                                                  |
|----------------|-------------------------------|--------------------------------------------------------------|
| `--dry-run`    | all commands                  | Preview changes without applying them                        |
| `--pre LABEL`  | patch, minor, major           | Create a pre-release version (e.g., `--pre rc`, `--pre beta`) |
| `--no-tag`     | patch, minor, major, merge    | Skip creating a git tag for the release                      |
| `--hard`       | rollback                      | Discard release changes entirely                             |
| `--ai-cmd`     | init                          | Set the AI CLI preset in `.relex.exs`                        |
