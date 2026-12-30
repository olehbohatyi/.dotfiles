# shellcheck shell=sh
# Settings that programs read only from environment variables, shared by bash
# and zsh. A program that finds its own config file doesn't need a line here.

# --- ripgrep ---
# It doesn't look for its config on its own, and prints an error on every search
# when the file is missing, so the path is set only when the file is there.
if [ -f "$HOME/.config/ripgrep/config" ]; then
  export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"
fi

# --- fd, eza: colors of file names ---
# The bright colors of the shell prompt:
#   91 red     broken links, setuid files, folders open to everyone
#   92 green   programs
#   93 yellow  folders
#   94 blue    devices, pipes, sockets
#   96 cyan    links
export LS_COLORS='di=93:ln=96:or=91:mi=91:ex=92:fi=0:pi=94:so=94:bd=94:cd=94:su=91:sg=91:tw=91:ow=91:st=94'
