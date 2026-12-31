# Zsh: only loads the files shared with bash.

[ -f "$HOME/.config/shell/prompt.sh" ] && . "$HOME/.config/shell/prompt.sh"

# Keys, only on this computer, never in git.
[ -f "$HOME/.secrets" ] && . "$HOME/.secrets"

# Order matters: PATH, then boy, then everything that looks for programs.
[ -f "$HOME/.config/shell/path.sh" ] && . "$HOME/.config/shell/path.sh"
[ -f "$HOME/.config/shell/env.sh" ] && . "$HOME/.config/shell/env.sh"
[ -f "$HOME/.config/zsh/completion.zsh" ] && . "$HOME/.config/zsh/completion.zsh"
[ -f "$HOME/.boy/init.sh" ] && . "$HOME/.boy/init.sh"
[ -f "$HOME/.config/shell/aliases.sh" ] && . "$HOME/.config/shell/aliases.sh"
