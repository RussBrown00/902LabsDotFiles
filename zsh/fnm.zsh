# Fast Node Manager
FNM_PATH="~/.fnm/bin"

# zsh `which` prints "fnm not found" on a miss, so a non-empty check is always true.
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env)"

  # Choose correct node on init
  fnm use --install-if-missing 2>/dev/null || fnm use --install-if-missing default >/dev/null 2>&1

  # Choose correct node on CD. --install-if-missing is a `fnm use` flag, not `fnm env`.
  eval "$(fnm env --use-on-cd)"

  # Used by apps like VIM/NVIM
  DEFAULT_FNM_MULTISHELL_PATH=$(
    fnm use default >/dev/null 2>&1
    fnm env | grep FNM_MULTISHELL_PATH | cut -d'"' -f2
  )
  DEFAULT_NPX="$DEFAULT_FNM_MULTISHELL_PATH/bin/npx"
fi

# Setup Cline
function cline {
  "$DEFAULT_FNM_MULTISHELL_PATH/bin/cline" "$@"
}

# Setup Agent Skills
#function skills {
#  "$DEFAULT_FNM_MULTISHELL_PATH/bin/skills" "$@"
#}

# Setup Agent Skills
function ocusage {
  OCUSAGE="$DEFAULT_FNM_MULTISHELL_PATH/bin/ccusage-opencode"

  if [ ! -f "$OCUSAGE" ]; then
    echo "Error: $OCUSAGE not found. Installing..."
    $DEFAULT_FNM_MULTISHELL_PATH/bin/npm install -g @ccusage/opencode@latest
  fi

  "$OCUSAGE" "$@"
}
