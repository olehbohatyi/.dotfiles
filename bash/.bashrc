# shellcheck shell=bash
# Bash: only loads the files shared with zsh. Login shells get here through
# .bash_profile.

[ -f "$HOME/.config/shell/prompt.sh" ] && . "$HOME/.config/shell/prompt.sh"

# Keys, only on this computer, never in git.
[ -f "$HOME/.secrets" ] && . "$HOME/.secrets"

# Order matters: PATH, then boy, then everything that looks for programs.
[ -f "$HOME/.config/shell/path.sh" ] && . "$HOME/.config/shell/path.sh"
[ -f "$HOME/.config/shell/env.sh" ] && . "$HOME/.config/shell/env.sh"
[ -f "$HOME/.boy/init.sh" ] && . "$HOME/.boy/init.sh"
[ -f "$HOME/.clirc" ] && . "$HOME/.clirc"
[ -f "$HOME/.config/shell/aliases.sh" ] && . "$HOME/.config/shell/aliases.sh"
