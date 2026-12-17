# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# Basic zsh configuration
autoload -Uz compinit
compinit

# History settings
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Basic completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
# Include dotfiles in tab completion without typing a leading "."
setopt GLOB_DOTS

# Initialize antidote
source $(brew --prefix)/share/antidote/antidote.zsh

# Initialize plugins
antidote load

# Load Starship
eval "$(starship init zsh)"

# fzf (Ctrl-R history, Ctrl-T files) and zoxide (z <dir>)
command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Load aliases
if [[ -f ~/.aliases ]]; then
    source ~/.aliases
fi

# Catppuccin colors for zsh-autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#585b70'

eval "$(mise activate zsh)"

# Machine-specific config (not tracked)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
