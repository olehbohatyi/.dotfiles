# shellcheck shell=sh
# Shell aliases shared by bash and zsh, sourced last from .bashrc and .zshrc so
# every installed program is already on PATH. An alias for a program is only
# set when that program is there.

# --- git ---
# g = git, and every git alias also works as one word: `git st` -> `gst`.
# The names come from ~/.config/git/aliases: add one there, get both.
if command -v git >/dev/null 2>&1; then
  alias g='git'
  for _name in $(git config -f "$HOME/.config/git/aliases" --name-only --get-regexp '^alias\.' 2>/dev/null); do
    _name=${_name#alias.}
    alias "g$_name=git $_name"
  done
  unset _name
fi

# --- boy: programs ---
# bi insert   br remove   bl listed   bs search   bu update
if command -v boy >/dev/null 2>&1; then
  for _cmd in i r l s u; do
    alias "b$_cmd=boy $_cmd"
  done
  unset _cmd
fi

# --- moy: dotfiles ---
# ma attach   md detach   ms status   mc config
if command -v moy >/dev/null 2>&1; then
  for _cmd in a d s c; do
    alias "m$_cmd=moy $_cmd"
  done
  unset _cmd
fi

# --- bat: view files ---
# cat, c   show a file with colors
if command -v bat >/dev/null 2>&1; then
  alias cat='bat'
  alias c='bat'
fi

# --- ripgrep: search inside files ---
# r   search text in this folder and below
if command -v rg >/dev/null 2>&1; then
  alias r='rg'
fi

# --- fd: find files by name ---
# f   search in this folder and below, hidden files too
# On Debian and Ubuntu the program is called fdfind.
if command -v fd >/dev/null 2>&1; then
  alias f='fd --hidden'
elif command -v fdfind >/dev/null 2>&1; then
  alias fd='fdfind'
  alias f='fdfind --hidden'
fi

# --- eza: list files ---
# ls   names             la   hidden files too
# ll   details and git   lt   tree, two levels
if command -v eza >/dev/null 2>&1; then
  alias ls='eza'
  alias ll='eza -la --git'
  alias la='eza -a'
  alias lt='eza --tree --level=2'
fi
