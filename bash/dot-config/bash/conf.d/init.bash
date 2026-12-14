if command -v direnv &>/dev/null; then
  eval "$(direnv hook bash)"
fi

if command -v pnpm &>/dev/null; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  case ":$PATH:" in
    *":$PNPM_HOME/bin:"*) ;;
    *) PATH="$PNPM_HOME/bin${PATH:+:$PATH}" ;;
  esac
  export PATH
fi

# vim: filetype=bash
