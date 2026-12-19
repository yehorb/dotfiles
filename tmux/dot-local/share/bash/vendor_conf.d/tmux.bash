tmux-refresh-environment() {
  if [[ -z ${TMUX:-} ]]; then
    echo 'Run tmux-refresh-environment inside tmux.' >&2
    return 1
  fi

  local tmux_env
  tmux_env=$(tmux show-environment -s) || return
  eval "$tmux_env"
}
