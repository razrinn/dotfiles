# ==============================================================================
# Performance profiling (set ZSH_DEBUGRC=1 to enable)
# ==============================================================================
if [ -n "${ZSH_DEBUGRC+1}" ]; then
    zmodload zsh/zprof
fi

# ==============================================================================
# Environment variables
# ==============================================================================
export EDITOR="/opt/homebrew/bin/nvim"
export NODE_OPTIONS="--max-old-space-size=8192"

# Cache brew prefix to avoid multiple slow calls
BREW_PREFIX=$(brew --prefix)

# ==============================================================================
# PATH configuration
# ==============================================================================
# Node.js package managers
export PNPM_HOME="/Users/ray/Library/pnpm"
export BUN_INSTALL="$HOME/.bun"

# Add to PATH
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$PNPM_HOME:$PATH"
export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin"

# ==============================================================================
# Shell options
# ==============================================================================
# History configuration
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=5000
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt incappendhistory
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# ==============================================================================
# Completion system
# ==============================================================================
autoload -Uz compinit
if [[ -n ${HOME}/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# ==============================================================================
# Aliases
# ==============================================================================
# Use -G for macOS BSD ls, or --color for GNU ls (from coreutils)
if ls --color &>/dev/null; then
    alias ls='ls -la --color'
else
    alias ls='ls -laG'
fi

# ==============================================================================
# External tools initialization
# ==============================================================================
eval "$(starship init zsh)"
eval "$(fnm env --use-on-cd --shell zsh)"
source <(fzf --zsh)

# Runtime environment setup
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# ==============================================================================
# Heavy plugins (load last for faster startup)
# ==============================================================================
source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $BREW_PREFIX/share/zsh-history-substring-search/zsh-history-substring-search.zsh

# ==============================================================================
# Performance profiling end
# ==============================================================================
if [ -n "${ZSH_DEBUGRC+1}" ]; then
    zprof
fi
