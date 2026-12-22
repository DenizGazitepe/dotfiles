# Sourced early by ~/.zshrc on Omarchy (mise.omarchy.toml deploys it).

# The Hyprland session already exports OMARCHY_PATH and PATH; this covers a
# zsh started from anywhere else.
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] &&
  emulate sh -c '. /usr/share/omarchy/default/bash/env-bootstrap'

export EDITOR="${EDITOR:-omarchy-launch-editor --inline}"
export BROWSER="${BROWSER:-omarchy-launch-browser}"

alias a='omarchy-agent --inline'
alias ca='agy --dangerously-skip-permissions'

# Omarchy's git worktree helpers: ga <branch> adds one, gd removes it. The
# other files in fns/ aren't all zsh-safe, so only this one is sourced.
[[ -r /usr/share/omarchy/default/bash/fns/worktrees ]] &&
  source /usr/share/omarchy/default/bash/fns/worktrees
