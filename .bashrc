
# ########################################
# Brew hints
# #########################################
export HOMEBREW_NO_ENV_HINTS=1

# ##########################################
# Basics
# ##########################################
export EDITOR=vim
export VISUAL=vim

# History (better defaults)
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoredups:erasedups
shopt -s histappend

# Append history instead of overwrite
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

# ##########################################
# Aliases
# ##########################################
alias kubectl="kubecolor"

# ##########################################
# Prompt (clean + useful)
# ##########################################
# Format: user@host:dir (git-branch)
parse_git_branch() {
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || return
  [ "$branch" = "HEAD" ] && return
  printf ' (%s)' "$branch"
}

PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[33m\]$(parse_git_branch)\[\e[0m\]\n$ '

# ##########################################
# Colors for ls (macOS)
# ##########################################
export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad

# ##########################################
# Autocomplete (brew bash)
# ##########################################
if [ -f /opt/homebrew/etc/profile.d/bash_completion.sh ]; then
  . /opt/homebrew/etc/profile.d/bash_completion.sh
fi

# ##########################################
# Nice extras
# ##########################################
# Faster cd
shopt -s autocd

# Fix Ctrl+S freeze
stty -ixon

