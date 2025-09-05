export EDITOR=nvim

AGKOZAK_PROMPT_CHAR=( ❯ ❯ ❮ )
source "/Users/stordahl/.dotfiles/prompt.sh"
source "/Users/stordahl/.dotfiles/alias.sh"

export FZF_DEFAULT_OPTS="
	--color=fg:#908caa,bg:#191724,hl:#ebbcba
	--color=fg+:#e0def4,bg+:#26233a,hl+:#ebbcba
	--color=border:#403d52,header:#31748f,gutter:#191724
	--color=spinner:#f6c177,info:#9ccfd8
	--color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"

export PATH="/nvim-macos-arm64:$PATH"

# pnpm
export PNPM_HOME="/Users/stordahl/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# zoxide
eval "$(zoxide init --cmd cd zsh)"

# vim mode
set -o vi

# opencode
export PATH=/Users/stordahl/.opencode/bin:$PATH
