# CLAUDE.md

Guidance for agents/contributors working in this repo.

## What this is

Personal dotfiles: shell/REPL config for Bash, Zsh, PowerShell, and
Ammonite, symlinked into `$HOME`. No application code, no installer and no
test suite — only startup scripts. Managed with
[moy](https://github.com/olehbohatyi/moy).

## Layout

```
amm/     .ammonite/ — Ammonite predef: helper.sc, import.sc, predef.sc
         .ammonite/.moyignore — keeps Ammonite's runtime files out
bash/    .bash_profile, .bashrc
zsh/     .zshrc, .config/zsh/ — completion.zsh, history.zsh,
         suggestions.zsh and the plugin it loads, zsh-autosuggestions.zsh
pwsh/    .config/powershell/profile.ps1
git/     .config/git/ — config and ignore (read by git natively) + aliases
         that config includes
shell/   .config/shell/ — shared by bash+zsh: rc.sh, sourced from both rc
         files, loads prompt.sh, path.sh, env.sh, aliases.sh
bat/     .config/bat/ — config, and two themes in the prompt's colors
micro/   .config/micro/ — settings.json, colorschemes/lambda.micro
ripgrep/ .config/ripgrep/config — rg colors, loaded via RIPGREP_CONFIG_PATH
fd/      .config/fd/ignore — read by fd natively, for every search
lsd/     .config/lsd/ — config.yaml (columns, date), colors.yaml
starship/ .config/starship.toml — the shared prompt, for Starship
moy/     .config/moy/moy.toml — moy's own config
```

Each top-level directory is a package that mirrors `$HOME` exactly:
`bash/.bashrc` → `~/.bashrc`. Don't add a file to a package unless it
belongs at that identical path under `$HOME`.

`pwsh/` follows the macOS/Linux path for PowerShell 7+. On Windows
`$PROFILE.CurrentUserAllHosts` resolves elsewhere, per edition and with
Documents-folder redirection, so ask `$PROFILE` there; never hardcode it.

`git/.config/git/config` is read by git natively, before `~/.gitconfig`, and
includes `aliases` by relative path. Never let either file own
`user.name`/`user.email`/signing config: those stay in `~/.gitconfig`. That
file must exist, or `git config --global` writes into the repo's `config`.

`git/.config/git/ignore` applies to every repository on the machine, so only
files that a tool makes by itself go there, never a name that can hold sources,
like `build/` or `lib/`. fd and rg skip what it lists too. Claude Code may have
made its own `~/.config/git/ignore`; its line is in ours, so move that file away
before attaching.

## The shared prompt

Same shape and colors in every shell:

```
λ <user> <dir> (<git-branch>) ∫
```

Cyan `λ`, red user, yellow dir, blue git branch, green `∫`. As
root/Administrator it drops to the standard (non-bright) end of the same
palette and swaps the sigil, keeping the directory and git segment:

```
<user> <dir> (<git-branch>) #
```

dark-red user (`\e[0;31m` / `%F{1}` / `DarkRed`), grey dir (`\e[0;37m` /
`%F{7}` / `Gray`), dim git branch (`\e[0;90m` / `%F{8}` / `DarkGray`). Change
the design in
`shell/.config/shell/prompt.sh`, `pwsh/.config/powershell/profile.ps1` **and
`amm/.ammonite/predef.sc`** together — never just one. All four render the
full shape including the git segment. Ammonite gets there through fansi
(`LightCyan`/`LightRed`/`LightYellow`/`LightBlue`/`LightGreen`), which emits
the same bright codes but closes each span with `\e[39m` instead of leaving
the color sticky the way the bash/zsh strings do — same result on screen.

bash and zsh share one `prompt.sh`: one `git_branch`, one list of colors, one
prompt string. Only the zero-width markers and the user/dir codes differ per
shell. `git_branch` lives there and nowhere else, so if the file is missing the
shell keeps its default prompt instead of calling a function that doesn't
exist. `rc.sh` sources it first: git is only needed when the prompt
is drawn, and Starship, if boy has it installed, replaces this prompt on
purpose. `starship/.config/starship.toml` draws the same shape and colors, so
change it together with the others; only the root variant is simpler there.
It also does more than the others, on purpose: `∫` turns red after an error and
yellow after Ctrl-C, and deep in a git repository the directory reads
`.dotfiles/…/shell`.

In all four the branch comes from `git branch --show-current`, or `git rev-parse --short
HEAD` when that is empty, so a detached HEAD reads `(abc1234)`, a new repo
without commits still shows its branch, and a directory outside any repo shows
no segment. pwsh saves and restores `$LASTEXITCODE` around these calls, or the
prompt would overwrite the exit code of the user's last command. In zsh a `%` in a branch name is
doubled, or the prompt would read it as a code. Don't pipe `git branch` through
sed: it costs a second process and scales with the branch count.

**Escapes must be marked zero-width.** bash wraps every sequence in
`\[ \]`, zsh in `%{ %}`. These tell readline/zle the bytes occupy no
columns; without them the shell counts all 46 escape bytes as printable and
believes an 80-column terminal has 1 usable column, which corrupts wrapping
on long lines and redraws during `Ctrl-R`. pwsh avoids the problem entirely
by writing the prompt with `Write-Host` rather than a string, and Ammonite
by letting fansi measure it. Any new colored prompt segment needs the
wrapper — it's invisible until a command gets long enough to wrap.

**zsh uses literal `\e[...m`, not `%F{n}`.** `%F` consults terminfo, so on a
TERM advertising only 8 colors (`xterm`, `linux`, `xterm-color`) every index
≥ 8 degrades to `\e[39m` — default foreground — and the prompt renders
colorless, while bash's hardcoded bytes stay colored. Verified across
`xterm-256color`/`xterm`/`screen`/`linux`/`dumb`: the literal form emits
identical bytes under all of them. In `prompt.sh` `$(git_branch)` is kept in
single quotes so it reaches the prompt as text and runs on every redraw —
double quotes there would freeze the branch at shell start.

**Color mapping** (pwsh shipped the wrong shade here twice — check this
when touching any prompt color): bash's bright codes (`\e[0;9Xm`) and zsh's
`%F{8-15}` map to PowerShell's plain color names (`Red`, `Green`, `Yellow`,
`Blue`, `Cyan`) — not `Dark*`. Standard/dim ANSI (`\e[0;3Xm` / `%F{0-7}`)
maps to `Dark*`. Git branch is bright blue everywhere: `\e[0;94m` / `%F{12}`
/ `Blue`.

## Per-language conventions

- **PowerShell**: follow https://learn.microsoft.com/en-us/powershell/.
  Comment-based help on any parameterized script. Full cmdlet names, not
  aliases. No Windows-only env vars (`$env:USERPROFILE`, `$env:USERNAME`)
  — gate on `$IsWindows` (absent in 5.1, which is always Windows). Get a
  path's leaf with `Split-Path -Leaf`, not `(Get-Item $x).BaseName` —
  `BaseName` strips what .NET treats as an "extension," which for a
  dotfile-style name like `.dotfiles` is the entire name, leaving `""`.
- **Zsh**: zsh-native (`%n`/`%~`, `setopt PROMPT_SUBST`, `[[ ]]`), not
  bash-isms — except prompt colors, which are literal escapes (see above).
  https://www.bash2zsh.com/zsh_refcard/refcard.pdf
- **Bash**: portable, quoted, `[ ]`/`[[ ]]`.
  https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html
  `.bash_profile` only sources `.bashrc` (login shells don't read it on their
  own; see below). `.bashrc` sources the shared files and holds the one setting
  that is only for bash: `BASH_SILENCE_DEPRECATION_WARNING`. In `.bash_profile`
  a plain `bash` would not see it.
- **Ammonite**: idiomatic Scala, https://ammonite.io/#Ammonite-REPL.
  `predef.sc` runs on every REPL start — keep it fast/side-effect-light.
  `helper.sc`/`import.sc` are opt-in via `$file`. Get a path segment with
  `os.Path.last`, **never `.baseName`** — os-lib strips what it reads as an
  extension, so `.dotfiles` (all "extension") returns `""` and blanks the
  prompt's directory, and `my.app` silently becomes `my`. `os.home.baseName`
  has the same failure on a `first.last`-style home directory. This is the
  exact trap described in the PowerShell bullet above; both languages have
  it, so check any new path-splitting code in either against a dotfile name.

## bash_profile vs bashrc

Login shells (Terminal.app, TTY, `bash -l`) read `.bash_profile`, not
`.bashrc`; non-login interactive shells read only `.bashrc`.
`.bash_profile` sources `.bashrc` so both get the same prompt/functions.

Neither `.bashrc` nor `.zshrc` holds logic: each only sources
`shell/.config/shell/rc.sh`, the one place that lists every other file. A new
shared file gets its guarded line there, not in the rc files. Order: prompt,
secrets, `path.sh`, `env.sh`, `completion.zsh`, `history.zsh`,
`suggestions.zsh`, boy, `aliases.sh`.

- PATH and boy come before anything that checks `command -v`.
- `completion.zsh` is loaded only in zsh. It needs `LS_COLORS` from `env.sh`,
  and what boy starts (zoxide) needs its `compinit`.
- `history.zsh` is loaded only in zsh. It uses `INC_APPEND_HISTORY`, not
  `SHARE_HISTORY`, on purpose: Up must not show commands from another window.
- `suggestions.zsh` is loaded only in zsh and holds the settings.
  `zsh-autosuggestions.zsh` next to it is the plugin, copied as it is (MIT): boy
  installs only programs with a command. Never edit it; to update, replace it and
  the version in `suggestions.zsh`. Suggestions come from history only: the
  `completion` strategy offers the first match by alphabet, `git chec` gave
  `git check-attr`.
- Keep plain `source` lines: inside a function, variables that a sourced file
  declares would become local.
- Without `rc.sh` a shell starts bare, without boy on PATH. After adding or
  renaming files in `shell/`, attach it before opening a new terminal.

## shell/.config/shell/env.sh

Settings that a program reads only from an environment variable. A program
that finds its own config file, like bat or git, gets no line here.

`RIPGREP_CONFIG_PATH` is set only when the file exists: with a missing
config rg still searches, but prints an error on every run, so an unguarded
export would be noise on any machine that hasn't linked `ripgrep` yet. Keep the `[ -f ]` test.

`LS_COLORS` is shared by fd and lsd, so a change shows in both.

Programs that need `eval "$(... init <shell>)"`, like zoxide, are not started
here or in any other file of this repo: boy writes that line to its own
`~/.boy/init.sh` when it installs them.

## shell/.config/shell/aliases.sh

Every shell alias, one commented block per program. `r` and `f` are only short names: never alias `rg`
over `grep` or `fd` over `find`, their options are different.

`f` adds `--hidden`, because almost everything in this repo is under a dot name
and plain `fd` finds nothing here. `fd/.config/fd/ignore` keeps `.git/` out of
the results. Debian and Ubuntu call the program `fdfind`, so both names are
checked.

`rc.sh` sources it last so `command -v` sees everything on PATH. Every
program's alias is gated on `command -v`, git included. `g` is a shell alias
for `git`, distinct from `git/.config/git/aliases` (those are `git <alias>`
subcommands) — they combine, e.g. `g aa`.

Every git alias also gets a one-word shell form (`git st` → `gst`), generated
at startup from the names in `~/.config/git/aliases`. Never list them by hand
here: add the alias to the git file and both forms appear.

boy and moy get two-letter aliases, program letter + command letter (`boy i` →
`bi`, `moy a` → `ma`), from a list of letters in a loop. A new command there
means one more letter in the list and in the comment above it.

## Unified tool colors

fd (through `env.sh`), lsd (both), bat, micro and ripgrep (their own configs) use
the same five bright-ANSI slots as the prompt: 9 red, 10 green, 11 yellow, 12
blue, 14 cyan. The table of what each color means is in `README.md`. **These are palette indices,
never RGB or hex.** That's what makes the tools track the terminal theme the
same way `%F{11}` does; hardcoding `38;2;r;g;b` anywhere here would freeze
one tool against a moving background. The prompt palette and this table are
one design — change the prompt in `shell/.config/shell/prompt.sh` +
`pwsh/.config/powershell/profile.ps1` and update `env.sh`,
the bat, lsd, micro and ripgrep configs and the README table in the same commit.

Each tool needs a different mechanism, and only one of the five is a
straightforward env var:

- **fd** reads `LS_COLORS` (so does GNU `ls`; BSD `ls` on macOS wants
  `LSCOLORS`, a different format, and is left alone because `ls` is aliased
  to lsd anyway).
- **lsd** reads `LS_COLORS` for file names and `colors.yaml` for the other
  columns. The date is the exception: its color is the `\e[94m` inside the date
  format in `config.yaml`. lsd writes palette colors as `38;5;12`, and
  Terminal.app shows that darker than the `94` of the git branch in the prompt.
  The format needs double quotes, and the code also ends up in piped output.
- **bat** ignores env colors, and its own `ansi` theme uses the standard
  colors, not the bright ones of the prompt. So it has its own themes in
  `bat/.config/bat/themes/`: `lambda` (default) and `prompt`. They use all eight
  bright colors, white and magenta included, and share the same roles: change a
  role in both. A color is a palette number: `#0b000000` is 11, bright yellow. bat compiles it on the first run, but after
  editing a theme or updating bat it needs `bat cache --build`; with an old
  cache bat stops with an error, and `cat` is aliased to it. If the theme file
  isn't linked, bat only warns and uses its default.
- **micro** has its own theme, `micro/.config/micro/colorschemes/lambda.micro`,
  with the roles of bat's `lambda`: change a role in both. Color names there are
  palette slots, `brightyellow` is 11. micro writes a setting changed inside it
  into `settings.json`, so into this repo. Its `.moyignore` is an allowlist, as
  in `amm/`: `buffers/` and `backups/` are micro's own.
- **rg** has no color env var at all, so they live in
  `ripgrep/.config/ripgrep/config`; `env.sh` tells rg where it is.

## amm/ — Ammonite's runtime directory

**Never symlink `~/.ammonite` as a whole directory — link the files.**
Ammonite writes `history`, `cache/`, `.scala-build/` and per-JDK `rt-*.jar`
files (hundreds of MB) there, and through a directory link they land in this
repo. moy links only files, so it is safe here. The same goes for any package
whose target directory is also the tool's runtime directory.

`amm/.ammonite/.moyignore` is an **allowlist**: ignore everything, re-include
`*.sc`. Don't convert it into a list of runtime file names: a denylist goes
stale the moment the tool writes somewhere new. It only affects moy, not git.

## Merging into a machine that already has dotfiles

Never copy a live `.bashrc`/`.zshrc` over the repo's version, or the other
way round, without keeping the old one — it silently drops whichever side
didn't win. Back up first, then merge anything machine-specific by hand.

## Testing changes

There is no test suite. Check syntax:

```bash
for f in bash/.bashrc bash/.bash_profile shell/.config/shell/*.sh; do bash -n "$f"; done
for f in zsh/.zshrc zsh/.config/zsh/*.zsh shell/.config/shell/*.sh; do zsh -n "$f"; done
```

```bash
pwsh -NoProfile -Command '$e=$null;$t=$null
[System.Management.Automation.Language.Parser]::ParseFile("pwsh/.config/powershell/profile.ps1",[ref]$t,[ref]$e) | Out-Null
if ($e.Count -eq 0) { "OK" } else { $e }'
```

After touching a prompt, also check by hand what has broken here before:
colors matching across shells, escapes marked zero-width, no `%F{n}` in the
zsh prompt, and a directory with a dotfile name
(`.dotfiles`) showing up in the prompt.
