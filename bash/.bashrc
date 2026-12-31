# shellcheck shell=bash
# Bash: everything shared with zsh is in the files that rc.sh loads. Login
# shells get here through .bash_profile.

# macOS: no reminder that zsh is the default shell now.
export BASH_SILENCE_DEPRECATION_WARNING=1

[ -f "$HOME/.config/shell/rc.sh" ] && . "$HOME/.config/shell/rc.sh"
