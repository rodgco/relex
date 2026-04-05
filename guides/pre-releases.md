# Pre-release Workflows

Relex supports pre-release versions (e.g. `1.2.0-dev.1`, `1.2.0-rc.1`) that are automatically inferred from the current git branch. This guide covers the full lifecycle.

## Branch-to-suffix mapping

| Branch pattern       | Suffix      | Example          |
|----------------------|-------------|------------------|
| `main` / `master`    | (none)      | `1.2.0`          |
| `develop` / `dev`    | `-dev.N`    | `1.2.0-dev.1`    |
| `release/*` / `rc/*` | `-rc.N`     | `1.2.0-rc.1`     |
| `beta/*`             | `-beta.N`   | `1.2.0-beta.1`   |
| `alpha/*`            | `-alpha.N`  | `1.2.0-alpha.1`  |

Custom mappings can be configured in [`.relex.exs`](configuration.md).

## Full lifecycle example

Starting from a stable release on `main`:

```
main:    1.1.0 (stable)
```

### 1. Start development

Branch off `main` to `develop` and bump minor:

```bash
git checkout -b develop
mix relex.minor
# 1.1.0 -> 1.2.0-dev.1
```

### 2. Iterate on develop

Each subsequent release on `develop` increments the counter:

```bash
mix relex.patch
# 1.2.0-dev.1 -> 1.2.0-dev.2

mix relex.patch
# 1.2.0-dev.2 -> 1.2.0-dev.3
```

Pre-release versions **skip tagging by default** to avoid polluting the tags list.

### 3. Release candidate

Branch off `develop` to `release/1.2.0`:

```bash
git checkout -b release/1.2.0
mix relex.patch
# 1.2.0-dev.3 -> 1.2.0-rc.1
```

The suffix switches automatically because `release/*` maps to `-rc`.

### 4. Promote to stable

Merge into `main` and promote:

```bash
git checkout main
git merge release/1.2.0
mix relex.merge
# 1.2.0-rc.2 -> 1.2.0
```

You can also bump higher during promotion:

```bash
mix relex.merge minor    # 1.2.0-rc.2 -> 1.3.0
mix relex.merge major    # 1.2.0-rc.2 -> 2.0.0
```

## Version transition rules

| Current version    | Command                    | Result          |
|--------------------|----------------------------|-----------------|
| `1.0.8`            | `mix relex.patch`          | `1.0.9`         |
| `1.0.8`            | `mix relex.minor`          | `1.1.0`         |
| `1.0.8`            | `mix relex.major`          | `2.0.0`         |
| `1.1.0` (develop)  | `mix relex.minor`          | `1.2.0-dev.1`   |
| `1.2.0-dev.1`      | `mix relex.patch`          | `1.2.0-dev.2`   |
| `1.2.0-dev.3` (rc) | `mix relex.patch`          | `1.2.0-rc.1`    |
| `1.2.0-rc.1`       | `mix relex.patch`          | `1.2.0-rc.2`    |
| `1.2.0-rc.2` (main)| `mix relex.merge`          | `1.2.0`         |

## Explicit `--pre` flag

On mapped branches, you can override the inferred suffix:

```bash
# on develop (normally -dev):
mix relex.patch --pre beta
# 1.2.0-dev.1 -> 1.2.0-beta.1
```

The `--pre` flag is **rejected on `main`/`master`** — release candidates should have their own branch.

## Unmapped branches

Releases from feature branches, bugfix branches, or any branch not in the mapping are **blocked**:

```
$ mix relex.patch
** (Mix) Releases are not allowed from branch "feature/my-thing".
Use main for stable releases or a mapped branch (develop, release/*, etc.) for pre-releases.
Configure custom branch mappings in .relex.exs: [branch_pre: %{...}]
```

## Tagging behavior

- **Stable releases** create an annotated git tag (`vX.Y.Z`)
- **Pre-release versions** skip tagging by default
- Use `--no-tag` to skip tagging on any release, including stable ones
