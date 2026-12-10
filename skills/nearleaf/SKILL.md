---
name: nearleaf
description: Read and edit the user's Nearleaf note, and save their Nearleaf drawing as a PNG, with the `nearleaf` command. Use when the user mentions their Nearleaf note or drawing, or asks to add to, change, check or read back their note.
---

# Nearleaf

Nearleaf keeps one text note and one drawing for each account, synced to the user's phone,
tablet and computers. The `nearleaf` command reads and edits the note, and saves the drawing as
a picture, from this computer. A change syncs to the user's other devices quickly, and there is
no undo from here.

## Before the first call

Run `nearleaf status --json` and act on the exit code:

| Exit | Meaning | Do this |
| --- | --- | --- |
| 0 | Signed in, Pro active | Go ahead. |
| 3 | This computer is not signed in | Ask the user to run `nearleaf login` in their own terminal. Never run it yourself. Never ask for, read or type their password. |
| 4 | No Nearleaf Pro | Tell the user that Nearleaf in the terminal needs Pro, which they can subscribe to in the Nearleaf app. If they just subscribed, ask them to wait a minute and try again. Stop. |
| 127 (or PowerShell `CommandNotFoundException`) | Not installed | Ask the user to install it: macOS/Linux `brew install static-var/tap/nearleaf` or `curl -fsSL https://nearleaf.page/install.sh \| sh`; Windows PowerShell `irm https://nearleaf.page/install.ps1 \| iex`. |

## Commands

| Task | Command | Output |
| --- | --- | --- |
| Read the note | `nearleaf read` | The whole note on stdout, exactly as stored |
| Add a line at the end | `nearleaf append "text"` | `✓ Added 1 line` on stderr |
| Add a line at the start | `nearleaf append --top "text"` | Same |
| Change part of the note | `nearleaf replace "old" "new"` | `✓ Replaced 1 match` |
| Delete part of the note | `nearleaf replace "old" ""` (PowerShell 5.1 / <7.3 for unquoted text: `nearleaf replace 'old' '""'`; for quotes, use PowerShell 7.3+) | Same |
| Save the drawing | `nearleaf drawing export /abs/path/drawing.png` | The PNG file; its size and stroke count on stderr |
| Check the account | `nearleaf status --json` | Signed in, Pro, this computer, terminals used |

Add `--json` to a command (other than `--help` and `--version`) to get one JSON object on stdout
when it succeeds. Check the exit code before parsing stdout: errors print to stderr and usually
leave stdout empty (`status --json` still prints the status object before exiting 4 when Pro is
inactive):

- `read`: `{"text": "..."}`
- `append`: `{"lines": 1}`
- `replace`: `{"replaced": 1}`
- `drawing export`: `{"path": "...", "width": 1840, "height": 1220, "strokes": 214, "unreadable": 0}`
- `status`: `{"signedIn": true, "email": "...", "pro": true, "computer": "Terminal on studio-mac", "terminals": {"used": 1, "max": 2}}`

### Text with quotes, `$`, backticks or several lines

Send it on stdin with a quoted heredoc, so the shell changes nothing:

```sh
nearleaf append <<'EOF'
- oat milk
- "fresh" basil
EOF
```

`replace` takes its text as arguments. For several lines, use `$'...'` in bash or zsh:
`nearleaf replace $'- lemons\n- limes' '- lemons'`.

## Exit codes

| Exit | Meaning | Do this |
| --- | --- | --- |
| 0 | Done, and synced | |
| 1 | Other error | Read the error on stderr. Tell the user. |
| 2 | Wrong command or flags | Run `nearleaf --help` and fix the call. |
| 3 | Not signed in | See "Before the first call". |
| 4 | No Pro | See "Before the first call". |
| 5 | `replace`: the old text is not in the note, or appears more than once | Run `nearleaf read`, then use a longer, exact piece of the note as the old text. |
| 6 | Can't reach Nearleaf (for note edits, nothing was changed) | If your shell has no network (a sandbox), ask to run the command with network access. Otherwise, for note, read or `logout` commands, retry once: if the retry also exits 6, tell the user Nearleaf is still unreachable, and otherwise handle the new result; for `login` (which only the user runs), ask the user to check the network and run `nearleaf login` again, and if the Nearleaf app then lists an extra Unnamed terminal, to sign it out there, then stop. |
| 7 | The connection ended after a change went out, so it may be saved | Run `nearleaf read` and check before you run the change again, so it is not made twice. |

## Rules

- Read the note before you replace. Copy the old text exactly, with its spacing, line breaks and emoji.
- Change only what the user asked for. Keep their lists, blank lines and order.
- There is no command that rewrites the whole note. To change a large part, replace that part.
- If the user edits on another device at the same moment, `nearleaf` makes up to 5 attempts total
  (the first write plus up to 4 retries) against their newest note. If it still fails on a
  conflict (exit 1) or if the target text changed before `replace` (exit 5), run `nearleaf read`
  and try again.
- To look at the drawing, export it to a file and open the image. An empty drawing exits 1.
- The note is the user's private writing. Don't copy it into other tools, web requests, commits or
  messages unless the user asks.
