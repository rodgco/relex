# AI-generated Changelog

Relex can automatically generate changelog entries using an AI CLI when the `[Unreleased]` section in `CHANGELOG.md` is empty.

## How it works

When you run a release command (`mix relex.patch`, `mix relex.minor`, etc.) and the `[Unreleased]` section has no entries, Relex will:

1. Find the last git tag
2. Gather all commit messages since that tag (`git log`)
3. Gather the full diff since that tag (`git diff`)
4. Build a prompt asking for a changelog entry using [Keep a Changelog](https://keepachangelog.com) headings
5. Pass the prompt to the configured AI CLI
6. Show you the suggested entry and ask for confirmation

You always get to review and approve before anything is written to `CHANGELOG.md`.

## Default: Claude Code

By default, Relex uses [Claude Code](https://claude.com/claude-code):

```bash
claude -p "<prompt>"
```

This requires the `claude` CLI to be installed and authenticated.

## Configuring a different AI CLI

Set the `ai_cmd` option in `.relex.exs`:

```elixir
# .relex.exs
[
  ai_cmd: {"gemini", ["-p"]}
]
```

The prompt is always appended as the last argument. So the above results in:

```bash
gemini -p "<prompt>"
```

### Presets

| Tool           | Configuration                  |
|----------------|--------------------------------|
| Claude Code    | `{"claude", ["-p"]}`           |
| Gemini CLI     | `{"gemini", ["-p"]}`           |
| GitHub Copilot | `{"gh", ["-p"]}`               |
| OpenAI Codex   | `{"codex", ["e"]}`             |

### Custom CLI

Any command that accepts a prompt as its last argument will work:

```elixir
[ai_cmd: {"my-tool", ["--format", "markdown"]}]
```

## Skipping AI generation

If you don't want AI-generated entries, simply keep the `[Unreleased]` section populated with your own entries before releasing. Relex only triggers the AI generation when the section is empty.

Alternatively, if no AI CLI is available, Relex will report the error and continue — it won't block your release.

## Prompt details

The prompt sent to the AI CLI includes:

- All commit messages since the last tag
- The full git diff since the last tag
- Instructions to use Keep a Changelog headings (`### Added`, `### Changed`, `### Fixed`, `### Removed`)
- A request for concise, single-line bullet points

The AI output is inserted directly under `## [Unreleased]` in `CHANGELOG.md` after your confirmation.
