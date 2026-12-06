#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
PROFILE=full

usage() {
  cat <<'USAGE'
Usage: ./setup-dev.sh [--profile full|dotfiles]

Profiles:
  full       Apply Stow links and install the mise toolchain (default)
  dotfiles   Apply Stow links only

System packages and services (zsh, Stow, mise, Docker, cloud CLIs, etc.) are
managed by the kittycloud Ansible playbooks, not installed by this script.
USAGE
}

while (($#)); do
  case "$1" in
    --profile)
      (($# >= 2)) || { echo "--profile requires a value" >&2; exit 2; }
      PROFILE="$2"
      shift 2
      ;;
    --profile=*)
      PROFILE="${1#*=}"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

require() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Required command '$1' is missing. Run the kittycloud Ansible dev profile first." >&2
    exit 1
  }
}

apply_stow() {
  local mode="$1"
  local ignore_args=(--ignore='.*migration-backup$' --ignore='.*disabled$')
  [[ "$(uname -s)" == Linux ]] && ignore_args+=(--ignore=ghostty)

  # Simulate first so a conflict does not leave a partially linked home.
  stow --dir="$DOTFILES_DIR/stow" --target="$HOME" --restow --no-folding \
    "${ignore_args[@]}" --simulate home

  if [[ "$mode" == apply ]]; then
    stow --dir="$DOTFILES_DIR/stow" --target="$HOME" --restow --no-folding \
      "${ignore_args[@]}" home
  fi
}

case "$PROFILE" in
  full|dotfiles) ;;
  *)
    echo "Unknown profile: $PROFILE" >&2
    usage >&2
    exit 2
    ;;
esac

require stow
apply_stow apply

if [[ "$PROFILE" == full ]]; then
  require mise
  mise install
fi

printf 'Dev bootstrap complete (profile: %s).\n' "$PROFILE"
printf 'Sign in to Claude Code and other providers interactively; credentials are not provisioned by this script.\n'
