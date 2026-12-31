# shellcheck shell=bash
# Bash: everything is in the files that rc.sh loads. Login shells get here
# through .bash_profile.
[ -f "$HOME/.config/shell/rc.sh" ] && . "$HOME/.config/shell/rc.sh"
