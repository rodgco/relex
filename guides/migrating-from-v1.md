# Migrating from v1.x

Relex 2.0 changes how the tool is distributed and configured. This guide covers everything you need to do to migrate.

## What changed

| Aspect | v1.x | v2.0 |
|--------|------|------|
| Distribution | Hex dependency in `mix.exs` | Mix archive (globally installed) |
| Configuration | `config :relex` in `config.exs` | `.relex.exs` dotfile in project root |
| Setup task | `mix relex.install` (requires Igniter) | `mix relex.init` (no dependencies) |
| Dependencies | `ex_doc`, `igniter` (optional) | None at runtime |

## Step-by-step migration

### 1. Remove the dependency

In your project's `mix.exs`, remove `relex` (or `rodar_release`) from your deps:

```elixir
# Remove this line:
{:relex, "~> 1.6"}
# or:
{:rodar_release, "~> 1.6"}
```

Run `mix deps.get` to update your lock file.

### 2. Install the archive

```bash
mix archive.install hex relex
```

### 3. Migrate configuration

If you had configuration in `config/config.exs`:

```elixir
# Old (remove this):
config :relex, :ai_cmd, {"gemini", ["-p"]}
config :relex, :branch_pre, %{"staging" => "rc"}
```

Create a `.relex.exs` file in your project root:

```elixir
# .relex.exs (add this):
[
  ai_cmd: {"gemini", ["-p"]},
  branch_pre: %{"staging" => "rc"}
]
```

Or run `mix relex.init` to generate a template and edit it.

### 4. Update CI/CD

If your CI installs project dependencies to get Relex tasks, update it to install the archive instead:

```yaml
# Before:
- run: mix deps.get

# After (add this step):
- run: mix archive.install hex relex --force
```

The `--force` flag skips the interactive confirmation prompt.

### 5. Rename (if migrating from `rodar_release`)

If you're also migrating from the old `rodar_release` name:

- Replace `mix rodar_release.*` with `mix relex.*` in any scripts or CI configs
- Replace `config :rodar_release` with the `.relex.exs` dotfile (see step 3)

## That's it

Your `CHANGELOG.md`, version in `mix.exs`, and git tags are all unchanged — Relex 2.0 works with the same project structure. Only the installation method and configuration location changed.
