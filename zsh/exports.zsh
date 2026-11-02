# Currently this path is appendend to dynamically when picking a ruby version
export PATH=bin:script:~/.rbenv/bin:~/.bin:node_modules/.bin:/usr/local/sbin:/usr/local/bin:/usr/local/share/npm/bin:~/.cabal/bin:$HOME/Library/Haskell/bin:$PATH
export PATH=$PATH:/opt/boxen/homebrew/opt/go/libexec/bin
export PATH="/usr/local/opt/libpq/bin:$PATH"

# Personal scripts shipped with these dotfiles (~/.zsh -> ~/.dotfiles/zsh)
export PATH="$HOME/.zsh/bin:$PATH"

CURRENT_DIRECTORY=$(pwd)

# Default opencode preferences, override by machine in ~/.zshrc
export OPENCODE_DISABLE_CLAUDE_CODE=1        # Disable all .claude support
export OPENCODE_DISABLE_CLAUDE_CODE_PROMPT=0 # Disable only ~/.claude/CLAUDE.md
export OPENCODE_DISABLE_CLAUDE_CODE_SKILLS=1 # Disable only .claude/skills

export HOMEBREW_NO_ENV_HINTS=1
export HOMEBREW_NO_AUTO_UPDATE=true

# Slack Dev Menu
export SLACK_DEVELOPER_MENU=true

# Disable Homebrew auto update
export HOMEBREW_NO_AUTO_UPDATE=true

# Setup terminal, and turn on colors
export LANG=en_US.UTF-8
export EDITOR=nvim
export KUBE_EDITOR=nvim
# Don't clobber the terminal's own TERM (Alacritty sets alacritty); only fall back if that terminfo is missing
if [ "$TERM" = "alacritty" ] && ! infocmp alacritty >/dev/null 2>&1; then
  export TERM=xterm-256color
fi
export CLICOLOR=1
export LSCOLORS=Gxfxcxdxbxegedabagacad
export LESS='--ignore-case --raw-control-chars'
export PAGER='most'

# This resolves issues install the mysql, postgres, and other gems with native non universal binary extensions
export ARCHFLAGS='-arch x86_64'

export LESS='--ignore-case --raw-control-chars'
export PAGER='most'
export EDITOR='nvim'
# export PYTHONPATH=/usr/local/lib/python2.6/site-packages

# CTAGS Sorting in VIM/Emacs is better behaved with this in place
export LC_COLLATE=C

LS_COLORS='di=1;34:fi=0:ln=31:pi=5:so=5:bd=5:cd=5:or=31:mi=0:ex=1;36:*.rpm=90:*.tar=1;31'
export LS_COLORS

# ZFZ / RipGrep Settings
export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'

#Python (expects pyenv)
export PYENV_ROOT="$HOME/.pyenv"
if ! command -v pyenv >/dev/null 2>&1 && [[ -x "$PYENV_ROOT/bin/pyenv" ]]; then
  export PATH="$PYENV_ROOT/bin:$PATH"
fi
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init - --no-rehash zsh)"
fi

# export PYTHONPATH=$(pyenv which python)
#

# NODE RELATED
# export NODE_TLS_REJECT_UNAUTHORIZED=0
export NODE_OPTIONS="${NODE_OPTIONS:+$NODE_OPTIONS }--disable-warning=Warning"
export NODE_USE_SYSTEM_CA=1

# RIPGREP
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"
