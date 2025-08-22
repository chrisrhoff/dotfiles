source ~/.commonrc

autoload -Uz vcs_info
precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst

autoload -U colors && colors

PROMPT='%{$fg[green]%}%n%{$reset_color%} ➜ %{$fg[cyan]%}%~%{$reset_color%} (%{$fg[red]%}${vcs_info_msg_0_}%{$reset_color%}) $ '
zstyle ':vcs_info:git:*' formats '%b'

bindkey -v

if command -v zoxide > /dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

. "$HOME/.local/bin/env"
