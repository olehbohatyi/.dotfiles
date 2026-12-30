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
