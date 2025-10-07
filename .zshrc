if [ -n "${ZSH_DEBUGRC+1}" ]; then
    zmodload zsh/zprof
fi


eval "$(starship init zsh)"
eval "$(fnm env --use-on-cd --shell zsh)"

source <(fzf --zsh)

# Cache brew prefix to avoid multiple slow calls
BREW_PREFIX=$(brew --prefix)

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

autoload -Uz compinit
if [[ -n ${HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

export NODE_OPTIONS="--max-old-space-size=8192"
export EDITOR="/opt/homebrew/bin/nvim"

export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin/"

alias ls='ls -la --color'

. "$HOME/.local/bin/env"
. "$HOME/.cargo/env"

if [ -n "${ZSH_DEBUGRC+1}" ]; then
    zprof
fi

# pnpm
export PNPM_HOME="/Users/ray/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# bun completions
[ -s "/Users/ray/.bun/_bun" ] && source "/Users/ray/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# opencode
export PATH=/Users/ray/.opencode/bin:$PATH

# Load these last for faster startup
source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $BREW_PREFIX/share/zsh-history-substring-search/zsh-history-substring-search.zsh
