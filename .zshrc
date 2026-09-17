export EDITOR=nvim

AGKOZAK_PROMPT_CHAR=( ❯ ❯ ❮ )
source "/Users/stordahl/.dotfiles/prompt.sh"
source "/Users/stordahl/.dotfiles/alias.sh"

export FZF_DEFAULT_OPTS="
	--color=fg:-1,bg:-1,hl:bright-red
	--color=fg+:bright-white,bg+:bright-black,hl+:bright-red
	--color=border:bright-black,header:blue,gutter:-1
	--color=spinner:yellow,info:cyan
	--color=pointer:magenta,marker:red,prompt:-1"

export PATH="/nvim-macos-arm64:$PATH"

# pnpm
export PNPM_HOME="/Users/stordahl/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# zoxide
eval "$(zoxide init --cmd cd zsh)"

# vim mode
set -o vi

# opencode
export PATH=/Users/stordahl/.opencode/bin:$PATH
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bun completions
[ -s "/Users/stordahl/.bun/_bun" ] && source "/Users/stordahl/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH:/Users/stordahl/.local/bin:/opt/homebrew/opt/postgresql@18/bin"
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
eval "$(jenv init -)"
