source "$HOME/.home/profile"
export HISTSIZE=500000 HISTFILESIZE=500000 HISTTIMEFORMAT="%F %T "
BASH_PROMPT_COLOR=`ansicode $PROMPT_COLOR`
BASH_PROMPT_ACCENT=`ansicode $PROMPT_ACCENT`
BASH_PROMPT_BODY=`ansicode $PROMPT_BODY`
PROMPT_SHELL=${PROMPT_SHELL:-bash}
if [[ "$SSH_CLIENT" || "$SSH_CONNECTION" || "$SSH_TTY" ]]; then PROMPT_SHELL+=' [[ SSH ]]'; fi
shopt -s histappend
shopt -s cmdhist
[[ -r "/usr/local/etc/profile.d/bash_completion.sh" ]] && . "/usr/local/etc/profile.d/bash_completion.sh"
if type __git_ps1 &> /dev/null; then GITPS1CMD='$(__git_ps1 "\[\e[$BASH_PROMPT_ACCENT\] (%s)")'; fi
export PS1="\[\e[$BASH_PROMPT_COLOR\]${PROMPT_USER:-\u}\[\e[m\] \[\e[$BASH_PROMPT_ACCENT\]${PROMPT_HOST:-\h}\[\e[m\] \[\e[$BASH_PROMPT_ACCENT\]${PROMPT_SHELL}\[\e[m\] \[\e[$BASH_PROMPT_ACCENT\]\t\[\e[$BASH_PROMPT_COLOR\] \w$GITPS1CMD
\[\e[$BASH_PROMPT_COLOR\]$PROMPT_ICON \[\e[m\]\[\e[$BASH_PROMPT_BODY\]"
if [[ "$PROMPT_TAG" ]]; then export PS1="\[\e[$BASH_PROMPT_COLOR\]$PROMPT_TAG\[\e[m\] $PS1"; fi
set enable-bracketed-paste on
alias dosh='PROMPT_COMMAND='"'"'PS1="\[\e[35m\]${PROMPT_ICON}${PWD//\//\\\\}>'"$GITPS1CMD"'\[\e[0m\] "'"'"
alias rez='PROMPT_COMMAND='"'"'PS1="'$PS1'"'"'"
