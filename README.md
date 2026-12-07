# mac-dev-setup

A human-in-the-loop bootstrap and dotfiles repo for my Apple Silicon Mac development machines. It favors Homebrew and keeps the base environment useful for Go and backend work without adding work-specific cloud credentials or configuration.

## What's included

- Zsh with Starship, zoxide, fzf/fzf-tab, autosuggestions, syntax highlighting, and a few small aliases.
- Go (the current Homebrew version), Git, and command-line tools: eza, fd, ripgrep, and Yazi.
- Ghostty, Zed, Obsidian, and OrbStack.
- Kubernetes CLI (`kubectl`), Helm, and k9s.
- Stow-managed Zsh, Starship, Ghostty, and Zed settings.
- An interactive terminal setup, a step-by-step guide, and an agent skill/prompt.

Rex is included in the guide as a manual install from its official download page. Rex for macOS requires macOS 15 or later. It is not installed by the Homebrew manifests.

## Requirements

- Apple Silicon Mac (`arm64`).
- macOS and an administrator account for installing Homebrew and apps that request it.
- Homebrew installed before running the setup wizard. The wizard will not install Homebrew or run privileged commands for you.

Install Homebrew using the current instructions at [brew.sh](https://brew.sh), reviewing the command before you run it.

## Quick start

From a clone of this repository:

```sh
./setup.sh
```

The wizard checks the machine architecture, displays each selected Brewfile before installing it, and asks separately before installing each group or linking dotfiles. It does not run `brew cleanup`, remove packages, silently upgrade existing packages, or overwrite conflicting dotfiles. If you choose to replace existing config files, it moves them into a timestamped backup under `~/.local/share/mac-dev-setup/backups/` first.

### Install groups

The wizard offers these groups:

- `Brewfile.core`: shell, Go, and everyday CLI tools.
- `Brewfile.apps`: Ghostty, Zed, Obsidian, and OrbStack.
- `Brewfile.kubernetes`: kubectl, Helm, and k9s.
- `Brewfile.extras`: Glow, an optional Markdown viewer.

Rex is installed separately from [its official macOS download page](https://www.superlogical.com/rex/docs/installation). Review its macOS 15+ requirement and the vendor's installer before proceeding.

## Manual guide

See [docs/setup-guide.md](docs/setup-guide.md) for a walkthrough and recovery notes. To ask a web-based coding agent to guide you, copy [docs/agent-prompt.md](docs/agent-prompt.md) into the conversation. The project-local skill is at `.agents/skills/mac-dev-setup/SKILL.md`.

## Dotfiles

The setup uses GNU Stow to link only the checked-in Zsh, Starship, Ghostty, and Zed configuration files. Obsidian vaults and application data, OrbStack state, credentials, and Kubernetes contexts are not included. Existing config is backed up only after the wizard shows the conflicts and you confirm.

Review the settings in `dotfiles/` and adjust them to taste. The Zed settings are intentionally small; the Go extension can install/manage its language server as needed.

## Updating

Run Homebrew updates explicitly when you want them, for example with `brew update` and `brew upgrade`. Go is not pinned in this repo: installing or upgrading it through Homebrew gets the current Homebrew stable formula. This repo does not automatically update apps or packages in the background.

## Privacy and safety

- No credentials, tokens, kubeconfigs, Obsidian vaults, or machine-specific state belong in this repo.
- The setup script shows package manifests and asks before each install/link operation.
- The setup script does not use `sudo`, execute remote scripts, or push to GitHub.
- Rex is downloaded manually from the official vendor page, not an unofficial package source.

## License

MIT. See [LICENSE](LICENSE).
