export EDITOR=nvim
AGKOZAK_PROMPT_CHAR=( ❯ ❯ ❮ )

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/.dotfiles}"
[[ -r "$DOTFILES_DIR/prompt.sh" ]] && source "$DOTFILES_DIR/prompt.sh"
[[ -r "$DOTFILES_DIR/alias.sh" ]] && source "$DOTFILES_DIR/alias.sh"

export FZF_DEFAULT_OPTS="
	--color=fg:-1,bg:-1,hl:bright-red
	--color=fg+:bright-white,bg+:bright-black,hl+:bright-red
	--color=border:bright-black,header:blue,gutter:-1
	--color=spinner:yellow,info:cyan
	--color=pointer:magenta,marker:red,prompt:-1"

export PATH="$HOME/.local/bin:$PATH"

# Prefer mise on Linux and newer installs; retain existing macOS version-manager
# fallbacks so this shared dotfiles repo remains usable on the Mac.
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
else
  if [[ "$OSTYPE" == darwin* ]]; then
    export VOLTA_HOME="$HOME/.volta"
    export PATH="$VOLTA_HOME/bin:$PATH"
  fi
  export NVM_DIR="$HOME/.nvm"
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
  if command -v jenv >/dev/null 2>&1; then
    eval "$(jenv init - zsh)"
  fi
fi

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init --cmd cd zsh)"
fi

# Ubuntu packages use these executable names; keep the usual CLI names portable.
if command -v batcat >/dev/null 2>&1 && ! command -v bat >/dev/null 2>&1; then
  alias bat=batcat
fi
if command -v fdfind >/dev/null 2>&1 && ! command -v fd >/dev/null 2>&1; then
  alias fd=fdfind
fi

if [[ -s "$HOME/.bun/_bun" ]]; then
  source "$HOME/.bun/_bun"
fi
if [[ -d "$HOME/.bun/bin" ]]; then
  export PATH="$HOME/.bun/bin:$PATH"
fi
if ! command -v opencode >/dev/null 2>&1 && [[ -x "$HOME/.opencode/bin/opencode" ]]; then
  export PATH="$HOME/.opencode/bin:$PATH"
fi

if [[ "$OSTYPE" == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"
  [[ -d "$PNPM_HOME" ]] && export PATH="$PNPM_HOME:$PATH"
  [[ -d /nvim-macos-arm64 ]] && export PATH="/nvim-macos-arm64:$PATH"
  [[ -d /opt/homebrew/opt/postgresql@18/bin ]] && export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"
  if ! command -v mise >/dev/null 2>&1 && [[ -d /opt/homebrew/opt/openjdk@17/bin ]]; then
    export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
  fi
fi

set -o vi
