# shellcheck shell=bash
# The prompt for bash and zsh:  λ user: dir (branch) ∫
# As root it is dimmer:         user dir (branch) #

# " (main)", or the short commit on a detached HEAD, or nothing outside git.
git_branch() {
  local branch
  branch=$(git branch --show-current 2>/dev/null) || return 0
  [ -n "$branch" ] || branch=$(git rev-parse --short HEAD 2>/dev/null)
  # zsh reads % in a prompt as a command, so a % in a branch name is doubled
  [ -z "${ZSH_VERSION-}" ] || branch=${branch//\%/%%}
  [ -z "$branch" ] || printf ' (%s)' "$branch"
}

_set_prompt() {
  local open close user dir branch='$(git_branch)'
  if [ -n "${ZSH_VERSION-}" ]; then
    setopt PROMPT_SUBST
    open=$'%{\e[0;' close='m%}' user='%n' dir='%1~'
  else
    open='\[\e[0;' close='m\]' user='\u' dir='\W'
  fi

  local red="${open}91$close" green="${open}92$close" yellow="${open}93$close"
  local blue="${open}94$close" cyan="${open}96$close" reset="${open%0;}0$close"
  local dark_red="${open}31$close" grey="${open}37$close" dim="${open}90$close"

  if [ "$(id -u)" -ne 0 ]; then
    PS1="${cyan}λ ${red}${user}${cyan}: ${yellow}${dir}${blue}${branch} ${green}∫ ${reset}"
  else
    PS1="${dark_red}${user} ${grey}${dir}${dim}${branch} ${dark_red}# ${reset}"
  fi
}
_set_prompt
unset -f _set_prompt
