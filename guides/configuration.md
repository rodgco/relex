# Configuration

Relex reads configuration from a `.relex.exs` file in your project root. This file is evaluated at runtime using the same mechanism as `.formatter.exs` — it must return a keyword list.

## Creating the config file

Run `mix relex.init` to generate a template, or create `.relex.exs` manually:

```elixir
# .relex.exs
[
  ai_cmd: {"gemini", ["-p"]},
  branch_pre: %{
    "staging" => "rc",
    ~r/^preview\// => "beta"
  }
]
```

Both keys are optional. If the file is missing or a key is omitted, defaults are used.

## Options

### `ai_cmd`

**Type:** `{command, args}` tuple
**Default:** `{"claude", ["-p"]}`

The AI CLI command used for [changelog generation](ai-changelog.md). When releasing with an empty `[Unreleased]` section in `CHANGELOG.md`, Relex gathers the git log and diff since the last tag and passes them as a prompt to this command.

The prompt is appended as the last argument to `args`.

**Presets:**

| Preset    | Value                 |
|-----------|-----------------------|
| Claude    | `{"claude", ["-p"]}`  |
| Gemini    | `{"gemini", ["-p"]}`  |
| Copilot   | `{"gh", ["-p"]}`      |
| Codex     | `{"codex", ["e"]}`    |

**Custom CLI example:**

```elixir
[ai_cmd: {"my-ai-tool", ["--stdin", "--format", "markdown"]}]
```

### `branch_pre`

**Type:** Map with string keys and/or regex keys, values are suffix strings
**Default:** `%{}` (uses built-in mappings only)

Custom branch-to-suffix mappings that extend the built-in defaults.

**Built-in mappings:**

| Branch pattern       | Suffix    |
|----------------------|-----------|
| `main` / `master`    | `nil` (stable) |
| `develop` / `dev`    | `"dev"`   |
| `release/*` / `rc/*` | `"rc"`    |
| `beta/*`             | `"beta"`  |
| `alpha/*`            | `"alpha"` |

**Custom mappings** are merged with (and can override) built-in defaults. Use exact strings for branch names and regex patterns for prefixes:

```elixir
[
  branch_pre: %{
    # Exact match
    "staging" => "rc",

    # Regex pattern
    ~r/^preview\// => "beta",

    # Override a built-in default
    "develop" => "snapshot"
  }
]
```

Custom regex patterns take **precedence** over built-in patterns (they are checked first).

## Source control

`.relex.exs` is project-specific configuration and should be committed to version control, just like `.formatter.exs`.
