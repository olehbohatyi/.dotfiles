# shellcheck shell=bash
# The one file .bashrc and .zshrc load. It loads everything else, in this order.
# A file that isn't there is skipped.

[ -f "$HOME/.config/shell/prompt.sh" ] && . "$HOME/.config/shell/prompt.sh"

# Keys, only on this computer, never in git.
[ -f "$HOME/.secrets" ] && . "$HOME/.secrets"

[ -f "$HOME/.config/shell/path.sh" ] && . "$HOME/.config/shell/path.sh"
[ -f "$HOME/.config/shell/env.sh" ] && . "$HOME/.config/shell/env.sh"

# What Tab suggests, zsh only. After env.sh, which has the colors.
[ -n "${ZSH_VERSION-}" ] && [ -f "$HOME/.config/zsh/completion.zsh" ] && . "$HOME/.config/zsh/completion.zsh"

# The commands you typed, zsh only: how many are kept, search with Up.
[ -n "${ZSH_VERSION-}" ] && [ -f "$HOME/.config/zsh/history.zsh" ] && . "$HOME/.config/zsh/history.zsh"

# The rest of a command in grey while you type, zsh only, from the history.
[ -n "${ZSH_VERSION-}" ] && [ -f "$HOME/.config/zsh/suggestions.zsh" ] && . "$HOME/.config/zsh/suggestions.zsh"

# Programs from boy. Before the aliases, which look for programs.
[ -f "$HOME/.boy/init.sh" ] && . "$HOME/.boy/init.sh"
[ -f "$HOME/.config/shell/aliases.sh" ] && . "$HOME/.config/shell/aliases.sh"
