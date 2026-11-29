# static-var/homebrew-tap

Homebrew tap for [`nearleaf`](https://nearleaf.page/agents) and [`build-brief`](https://bb.staticvar.dev).

## nearleaf

The command line for [Nearleaf](https://nearleaf.page), a calm, single-note app with end-to-end encrypted sync. Lets you and your coding agents (Claude Code, Codex, Cursor, Copilot, Gemini CLI, OpenCode, Kiro) read and edit your note, and export your drawing to a PNG file. `nearleaf` keeps no local cache of your note. `nearleaf read` prints plaintext to stdout, which an agent and its AI provider can see; shell history can retain command arguments; and `nearleaf drawing export <path>` writes a PNG to the path you specify. Needs Nearleaf Pro.

### Install

```sh
brew install static-var/tap/nearleaf
```

Supported targets: macOS on Apple silicon (arm64) and Linux (x64, arm64). For Windows or direct shell installers, see [nearleaf.page/agents](https://nearleaf.page/agents).

### Setup

```sh
nearleaf login
nearleaf skill install
```

If you prefer installing the agent skill from this repository (`skills/nearleaf/SKILL.md`) instead of running `nearleaf skill install`, decline the skill offer during `nearleaf login` and run `npx skills add static-var/homebrew-tap`. A copy installed that way does not auto-refresh when you update `nearleaf`, and if installed globally into `~/.agents/skills/nearleaf`, `nearleaf skill install` will refuse to overwrite it.

### Commands

| Task | Command |
| --- | --- |
| Read the note | `nearleaf read` |
| Add a line at the end | `nearleaf append "text"` |
| Add a line at the start | `nearleaf append --top "text"` |
| Change part of the note | `nearleaf replace "old" "new"` |
| Delete part of the note | `nearleaf replace "old" ""` |
| Save the drawing as PNG | `nearleaf drawing export drawing.png` |
| Check account and Pro status | `nearleaf status --json` |
| Sign in or sign out | `nearleaf login` / `nearleaf logout` |
| Manage the agent skill | `nearleaf skill` / `nearleaf skill install` / `nearleaf skill uninstall` / `nearleaf skill show` |

Add `--json` to a command (other than `--help` and `--version`) for one JSON object on stdout on success. Check the exit code before parsing stdout: errors print to stderr and usually leave stdout empty (`status --json` still prints the status object before exiting 4 when Pro is inactive). Full guide and privacy details: [nearleaf.page/agents](https://nearleaf.page/agents).

---

## build-brief

Reduce noisy Gradle output into concise build summaries.

```sh
brew install static-var/tap/build-brief
```

More at [bb.staticvar.dev](https://bb.staticvar.dev).
