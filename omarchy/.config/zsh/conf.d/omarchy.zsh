# Sourced early by ~/.zshrc on Omarchy (mise.omarchy.toml deploys it).

# The Hyprland session already exports OMARCHY_PATH and PATH; this covers a
# zsh started from anywhere else.
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] &&
  emulate sh -c '. /usr/share/omarchy/default/bash/env-bootstrap'

export EDITOR="${EDITOR:-omarchy-launch-editor --inline}"
export BROWSER="${BROWSER:-omarchy-launch-browser}"

alias a='omarchy-agent --inline'

# Omarchy's claude and codex dispatchers run the CLI as the account chosen
# with `omarchy agent account use`, so they must come first on PATH. mise
# puts its tool directories in front each time it updates PATH, so put the
# dispatchers back after every update, as Omarchy's bash setup does. mise is
# activated later in ~/.zshrc, so its hook is extended at the first prompt.
_omarchy_agent_accounts_first() {
  local dir=$HOME/.local/state/omarchy/agent-accounts/bin
  [[ -d $dir && ${path[1]} != $dir ]] && path=("$dir" "${(@)path:#$dir}")
  return 0
}
_omarchy_agent_accounts_hook() {
  add-zsh-hook -d precmd _omarchy_agent_accounts_hook
  unfunction _omarchy_agent_accounts_hook
  (( $+functions[_mise_hook] )) &&
    functions[_mise_hook]+=$'\n_omarchy_agent_accounts_first'
  _omarchy_agent_accounts_first
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd _omarchy_agent_accounts_hook
