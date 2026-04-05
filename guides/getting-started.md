# Getting Started

## Installation

Install Relex as a mix archive so the tasks are available in any Elixir project:

```bash
mix archive.install hex relex
```

To update later:

```bash
mix archive.install hex relex --force
```

## Setting up a project

Run the init task in your project root:

```bash
mix relex.init
```

This creates two files (if they don't already exist):

- **`CHANGELOG.md`** — a [Keep a Changelog](https://keepachangelog.com) template seeded with your current version
- **`.relex.exs`** — a configuration file with commented defaults

You can also set an AI CLI preset during init:

```bash
mix relex.init --ai-cmd gemini
```

## Your first release

Make sure your changes are committed, then:

```bash
mix relex.patch
```

This will:

1. Bump the patch version in `mix.exs` (e.g. `1.0.0` to `1.0.1`)
2. Update `CHANGELOG.md` with the release date
3. Commit the changes with message `release: v1.0.1`
4. Create an annotated git tag `v1.0.1`

Then push:

```bash
git push origin main v1.0.1
```

## Preview before releasing

Use `--dry-run` to see what would happen without making changes:

```bash
mix relex.patch --dry-run
```

## What's next

- Learn about [pre-release workflows](pre-releases.md) with development and release branches
- Configure Relex with a [`.relex.exs` file](configuration.md)
- See all available [commands](commands.md)
