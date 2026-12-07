#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$ROOT_DIR/dotfiles"

confirm() {
  local answer
  read -r -p "$1 [y/N] " answer
  [[ "$answer" == "y" || "$answer" == "Y" || "$answer" == "yes" || "$answer" == "YES" ]]
}

if [[ "$(uname -s)" != "Darwin" ]]; then
  printf 'This setup supports macOS only.\n' >&2
  exit 1
fi

if [[ "$(uname -m)" != "arm64" ]]; then
  printf 'This setup targets Apple Silicon (arm64); detected %s. No changes made.\n' "$(uname -m)" >&2
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  printf 'Homebrew is required. Review the current installation instructions at https://brew.sh, install it, then rerun this script.\n' >&2
  exit 1
fi

printf '\nmac-dev-setup for Apple Silicon macOS\n'
printf 'Repository: %s\n' "$ROOT_DIR"
printf 'No packages will be removed, and no existing package will be upgraded by this script.\n'
printf 'Each install group and dotfile operation requires a separate confirmation.\n\n'

install_group() {
  local group="$1"
  local title="$2"
  local manifest="$ROOT_DIR/Brewfile.$group"

  printf '\n=== %s ===\n' "$title"
  cat "$manifest"
  if confirm "Install this group with Homebrew Bundle?"; then
    brew bundle install --no-upgrade --file "$manifest"
  else
    printf 'Skipped %s.\n' "$title"
  fi
}

install_group core 'Core shell and development tools'
install_group apps 'Desktop applications'
install_group kubernetes 'Kubernetes tools'
install_group extras 'Optional extras'

apply_dotfiles() {
  local -a targets sources relatives conflicts
  local index target source relative backup_root backup_dir

  targets=(
    "$HOME/.zshrc"
    "$HOME/.config/starship.toml"
    "$HOME/.config/ghostty/config"
    "$HOME/Library/Application Support/Zed/settings.json"
  )
  sources=(
    "$DOTFILES_DIR/zsh/.zshrc"
    "$DOTFILES_DIR/starship/.config/starship.toml"
    "$DOTFILES_DIR/ghostty/.config/ghostty/config"
    "$DOTFILES_DIR/zed/Library/Application Support/Zed/settings.json"
  )
  relatives=(
    '.zshrc'
    '.config/starship.toml'
    '.config/ghostty/config'
    'Library/Application Support/Zed/settings.json'
  )
  conflicts=()

  if ! command -v stow >/dev/null 2>&1; then
    printf 'GNU Stow is not installed. Select the core group first, then rerun setup.sh to link dotfiles.\n'
    return
  fi

  for index in "${!targets[@]}"; do
    target="${targets[$index]}"
    source="${sources[$index]}"
    if [[ ( -e "$target" || -L "$target" ) && ! ( -e "$source" && "$target" -ef "$source" ) ]]; then
      conflicts+=("$index")
    fi
  done

  if ((${#conflicts[@]} > 0)); then
    printf '\nExisting files conflict with these dotfiles:\n'
    for index in "${conflicts[@]}"; do
      printf '  %s\n' "${targets[$index]}"
    done
    printf 'If you continue, these entries will be moved (not deleted) into a timestamped backup directory.\n'
    if ! confirm 'Back up the listed entries and link the repository dotfiles?'; then
      printf 'Left existing config untouched; skipped dotfile linking.\n'
      return
    fi

    backup_root="$HOME/.local/share/mac-dev-setup/backups"
    mkdir -p "$backup_root"
    backup_dir="$(mktemp -d "$backup_root/backup.XXXXXX")"
    for index in "${conflicts[@]}"; do
      target="${targets[$index]}"
      relative="${relatives[$index]}"
      mkdir -p "$backup_dir/$(dirname -- "$relative")"
      mv "$target" "$backup_dir/$relative"
    done
    printf 'Backups saved under %s\n' "$backup_dir"
  fi

  stow --dir="$DOTFILES_DIR" --target="$HOME" zsh starship ghostty zed
  printf 'Dotfiles linked. Open a new terminal or reload Zsh to use the shell configuration.\n'
}

if confirm 'Link the repository Zsh, Starship, Ghostty, and Zed settings?'; then
  apply_dotfiles
else
  printf 'Skipped dotfile linking.\n'
fi

printf '\nRex is installed separately from its official download page:\n'
printf '  https://www.superlogical.com/rex/docs/installation\n'
printf 'Rex for macOS requires macOS 15 or later. Review the vendor instructions before installing.\n'
printf '\nSetup selections are complete. No GitHub remote, commit, or push was created.\n'
