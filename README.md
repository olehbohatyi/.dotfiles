# .dotfiles

My shell config for Bash, Zsh, PowerShell (Windows PowerShell 5.1 and
PowerShell 7+), and the Ammonite Scala REPL. One prompt shape and color
scheme across all of them, symlinked from this repo into `$HOME`.

> These dotfiles are for me. This README is for me with amnesia.

Managed with [moy](https://github.com/olehbohatyi/moy), my small dotfiles
manager.

## What's here

```
amm/     .ammonite/ — Ammonite REPL predef: helper.sc, import.sc, predef.sc
bash/    .bash_profile, .bashrc
zsh/     .zshrc, .config/zsh/ — what Tab suggests, history of commands,
         grey suggestions while you type
pwsh/    .config/powershell/profile.ps1
git/     .config/git/ — config, the aliases it includes, and ignore: files
         that never go into any repository
shell/   .config/shell/ — shared by bash+zsh: rc.sh loads prompt.sh,
         path.sh, env.sh and aliases.sh
bat/     .config/bat/ — config, and two themes in the prompt's colors
micro/   .config/micro/ — editor settings, and a theme in the prompt's colors
ripgrep/ .config/ripgrep/config — search colors
fd/      .config/fd/ignore — what fd never searches
lsd/     .config/lsd/ — columns of the long view, and their colors
starship/ .config/starship.toml — the same prompt, drawn by Starship
moy/     .config/moy/moy.toml — moy's own config
```

Each folder is a package, and the paths inside it repeat `$HOME`:
`zsh/.zshrc` belongs at `~/.zshrc`.

See [CLAUDE.md](CLAUDE.md) for the conventions each of these follows and the
reasoning behind the layout.

## Installing

### On a new Mac

[boy](https://github.com/olehbohatyi/boy) installs programs,
[moy](https://github.com/olehbohatyi/moy) links these files. Both are for
Intel Macs only, for now.

```bash
# 1. boy. It offers to add a line to ~/.zshrc: press Enter for no, these
#    dotfiles already have it.
curl -fsSL https://github.com/olehbohatyi/boy/raw/main/install.sh | sh
#    Turn boy on in this window only. New ones get it from the dotfiles.
source ~/.boy/init.sh

# 2. git and moy. Set your name and email now, before the dotfiles are
#    attached: then git keeps them in ~/.gitconfig, not in this repo.
boy i git moy
git config --global user.name "Your Name"
git config --global user.email "you@example.com"

# 3. These dotfiles.
git clone https://github.com/olehbohatyi/.dotfiles.git ~/.dotfiles
moy c ~/.dotfiles
moy a --dry-run     # see what would happen
moy a               # attach everything, or one package: moy a zsh
```

Open a new terminal. Then add the programs you want, for example
`boy i bat fd lsd ripgrep zoxide`: their aliases and settings are already here and
turn on by themselves.

If a file is already there, `moy` asks before touching it. See its README for
the details.

### By hand

Link the files you want. `ln -s` refuses to replace an existing file, so move
yours away first and merge anything machine-specific afterwards.

```bash
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
mkdir -p ~/.config/zsh
ln -s ~/.dotfiles/zsh/.config/zsh/completion.zsh ~/.config/zsh/completion.zsh
ln -s ~/.dotfiles/zsh/.config/zsh/history.zsh ~/.config/zsh/history.zsh
ln -s ~/.dotfiles/zsh/.config/zsh/suggestions.zsh ~/.config/zsh/suggestions.zsh
ln -s ~/.dotfiles/zsh/.config/zsh/zsh-autosuggestions.zsh ~/.config/zsh/zsh-autosuggestions.zsh
mkdir -p ~/.config/git ~/.config/shell
ln -s ~/.dotfiles/git/.config/git/config ~/.config/git/config
ln -s ~/.dotfiles/git/.config/git/aliases ~/.config/git/aliases
ln -s ~/.dotfiles/git/.config/git/ignore ~/.config/git/ignore
ln -s ~/.dotfiles/shell/.config/shell/*.sh ~/.config/shell/
mkdir -p ~/.config/bat/themes
ln -s ~/.dotfiles/bat/.config/bat/config ~/.config/bat/config
ln -s ~/.dotfiles/bat/.config/bat/themes/*.tmTheme ~/.config/bat/themes/
mkdir -p ~/.config/ripgrep
ln -s ~/.dotfiles/ripgrep/.config/ripgrep/config ~/.config/ripgrep/config
mkdir -p ~/.config/fd
ln -s ~/.dotfiles/fd/.config/fd/ignore ~/.config/fd/ignore
mkdir -p ~/.config/micro/colorschemes
ln -s ~/.dotfiles/micro/.config/micro/settings.json ~/.config/micro/settings.json
ln -s ~/.dotfiles/micro/.config/micro/colorschemes/lambda.micro ~/.config/micro/colorschemes/
mkdir -p ~/.config/lsd
ln -s ~/.dotfiles/lsd/.config/lsd/*.yaml ~/.config/lsd/
```

For Ammonite, link the `.sc` files one by one, not the whole `~/.ammonite`
folder: Ammonite also keeps its history and cache there.

On Windows the PowerShell profile lives elsewhere: link or copy
`pwsh/.config/powershell/profile.ps1` to the path that
`$PROFILE.CurrentUserAllHosts` prints, once per PowerShell edition.

## Git aliases

`git/.config/git/aliases` — short names grouped by first letter: add (`a`,
`aa`, `ap`, `ua`), commit (`ci`, `cm`, `ca`, `cam`), branches (`br`, `brd`,
`brm`, `sw`, `swc`), log (`l`, `ll`, `lg`, `last`), stash (`ss`, `sf`, `sl`,
`sp`), rebase (`rbi`, `rbc`, `rba`), server (`f`, `fa`, `up`, `p`, `pf`).
Plain words change the last commit (`fix`, `msg`, `undo`) or delete merged
branches (`tidy`). `git al` lists them all; the file itself explains each one.

The two undo directions are easy to mix up: `ua` keeps your edits and just
clears the index, `sf` puts the edits away in the stash, and `git sp` brings
them back.

Git reads `~/.config/git/config` on its own, and that file includes the
aliases, so linking both files is enough. Your name, email and signing config
stay in `~/.gitconfig`, outside this repo. On a new machine set them before
linking these files, as in [Installing](#on-a-new-mac): without `~/.gitconfig`,
`git config --global` writes them into the repo's `config`.

`shell/.config/shell/aliases.sh` also aliases the base command itself: `g` → `git`. It's a
separate mechanism (a shell alias, not a git alias) so the two combine —
`g aa`, `g st`, `g f` (fetch) all work. Every git alias also works as one
word: `gst`, `gaa`, `gcm "message"`. Those are generated from the git file when
the shell starts, so a new git alias gets its `g` form by itself.

## boy and moy aliases

Two letters each: the program, then its command. They live in
`shell/.config/shell/aliases.sh` and appear only if the program is installed.

| [boy](https://github.com/olehbohatyi/boy), programs | [moy](https://github.com/olehbohatyi/moy), dotfiles |
|---|---|
| `bi` insert | `ma` attach |
| `br` remove | `md` detach |
| `bl` listed | `ms` status |
| `bs` search | `mc` config |
| `bu` update | |

## Modern CLI tools

`shell/.config/shell/aliases.sh` (sourced by both bash and zsh) wires these in
*if installed* — nothing breaks if they're not, each one is behind a
`command -v` check. Install any of these however you like (`brew install
lsd`, `apt install bat`, ...) and restart your shell — no repo changes
needed.

| Tool | Alias / integration | Example commands |
|---|---|---|
| [`bat`](https://github.com/sharkdp/bat) | `cat` / `c` → `bat` | `cat file.rs` / `c file.rs` — syntax-highlighted view (via the alias)<br>`bat -A file.txt` — show non-printable characters<br>`git diff \| bat` — colorized diff paging |
| [`lsd`](https://github.com/lsd-rs/lsd) | `ls` / `ll` / `la` / `lt` | `ls` — colors (`lsd`)<br>`ll` — long listing with git status (`lsd -lA --git`)<br>`lt` — 2-level tree view (`lsd --tree --depth 2`) |
| [`fd`](https://github.com/sharkdp/fd) | `f` → `fd --hidden` (`fdfind` on Debian/Ubuntu) | `f pattern` — find files/dirs matching pattern, hidden ones too<br>`f -e md` — find by extension<br>`f -t d node_modules` — find directories only |
| [`ripgrep`](https://github.com/BurntSushi/ripgrep) | `r` → `rg` | `r "TODO"` — recursive search from here<br>`r -i "error" src/` — case-insensitive, scoped to a dir<br>`r -l "foo"` — list matching filenames only |
| [`zoxide`](https://github.com/ajeetdsouza/zoxide) | adds `z`, started by boy | `z dotfiles` — jump to the best match for "dotfiles"<br>`z foo bar` — match on multiple terms<br>`z -` — jump back to the previous directory |

### One palette across all of them

Out of the box each of these tools picks its own colors, so a directory is
one shade in `ls` and a different one in `fd`. They are all pointed at
the same five bright-ANSI slots the prompt uses:

| Slot | Color | In the prompt | In the tools |
|---|---|---|---|
| 9 | bright red | username | your username in `ll`, broken links, deleted files, the `rg` match |
| 10 | bright green | `∫` | executables, git-new |
| 11 | bright yellow | directory | directories, `rg` paths, git-modified |
| 12 | bright blue | git branch | dates, renames, device/special files |
| 14 | bright cyan | `λ` | symlinks, file sizes |

They're palette *indices*, not fixed RGB, so they resolve against whatever
your terminal theme defines — switch terminal themes and the tools move with
the prompt instead of staying stuck on their own hardcoded colors.

How each tool gets there: `fd` and `lsd` read `LS_COLORS` for file
names; the other columns of `lsd` have their own file,
`lsd/.config/lsd/colors.yaml`; `bat` has two
themes in `bat/.config/bat/themes/`, `lambda` by default and `prompt` (if bat stops with an error after an
update, run `bat cache --build`); `micro` has its own `lambda` in
`micro/.config/micro/colorschemes/`; `rg` has no color env var at all, so it reads
`ripgrep/.config/ripgrep/config`, whose path is set in
`shell/.config/shell/env.sh`.

**macOS / Linux:** [Homebrew](https://brew.sh/).

**Windows:** [Windows Terminal](https://github.com/microsoft/terminal),
[`winget`](https://learn.microsoft.com/en-us/windows/package-manager/winget/) or
[Scoop](https://scoop.sh/), [`PSReadLine`](https://learn.microsoft.com/en-us/powershell/module/psreadline/)
(tab completion/history, ships with PowerShell 7+), [`gsudo`](https://github.com/gerardog/gsudo)
(a Windows `sudo`).

## Roadmap

- [ ] `shellcheck`/PSScriptAnalyzer wired into CI

---

MIT licensed, see [LICENSE](LICENSE).
