# shellcheck shell=sh
# PATH shared by bash and zsh. The last folder in the list ends up first.
# Skips folders that do not exist or are already there, so a shell started
# inside another one does not add them twice.
for _dir in "$HOME/.local/bin" "$HOME/.cargo/bin"; do
  case ":$PATH:" in
    *":$_dir:"*) ;;
    *) [ -d "$_dir" ] && PATH="$_dir:$PATH" ;;
  esac
done
export PATH
unset _dir
