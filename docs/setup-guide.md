# Setup guide

This guide is for a fresh Apple Silicon Mac. The setup is deliberately interactive: read each package list and approve installs/config changes yourself.

## 1. Check the Mac

Open Terminal and check the architecture and macOS version:

```sh
uname -m
sw_vers -productVersion
```

The architecture should be `arm64`. Rex for macOS requires macOS 15 or later; the rest of this repo is independent of Rex.

## 2. Install Homebrew

Use the current instructions at [brew.sh](https://brew.sh). Review the official command and its output before approving it. This repo does not install Homebrew for you.

Then verify:

```sh
brew --version
```

## 3. Get the repository

If you have already pushed your copy to GitHub, clone it to your Desktop (replace the account name with your own):

```sh
git clone https://github.com/YOUR_GITHUB_ACCOUNT/mac-dev-setup.git ~/Desktop/mac-dev-setup
cd ~/Desktop/mac-dev-setup
```

For the initial local copy, open `~/Desktop/mac-dev-setup` directly instead.

## 4. Review and run the interactive setup

Read `Brewfile.core`, `Brewfile.apps`, `Brewfile.kubernetes`, and `Brewfile.extras` first. Then run:

```sh
./setup.sh
```

The script checks for Apple Silicon and Homebrew. It displays each group and asks before installing it. You can skip any group. Existing packages are not upgraded by this script.

The dotfile step offers to link Zsh, Starship, Ghostty, and Zed settings. GNU Stow will not silently replace your files. If a target conflicts, the script lists it and asks before moving it to `~/.local/share/mac-dev-setup/backups/` and creating the links. Declining leaves your current files alone.

Open a new terminal after linking, or reload the shell with `exec zsh`.

## 5. Install Rex manually

Use the [official Rex macOS installation page](https://www.superlogical.com/rex/docs/installation). Confirm the macOS 15+ requirement and review the vendor's instructions. Rex is intentionally not installed from a third-party cask by this repo.

## 6. Check the result

```sh
go version
fzf --version
zoxide --version
kubectl version --client
helm version
k9s version
```

Open Ghostty, Zed, Obsidian, OrbStack, and Rex once to finish any first-run setup or sign-in. Keep personal vaults, container state, kube contexts, and credentials on the machine; they do not belong in this repository.

## Updating later

Package updates are explicit. When you choose to update, run `brew update` and `brew upgrade` yourself. Go follows Homebrew's current stable formula; this repo does not pin it to a project-specific version.

## If something goes wrong

- **Homebrew not found:** install it from [brew.sh](https://brew.sh), then rerun `./setup.sh`.
- **Stow conflict:** the wizard reports the existing path. If you decline the backup, resolve the conflict manually and rerun the setup.
- **Want to undo linked dotfiles:** remove only the symlinks created by Stow with `stow --dir="$HOME/Desktop/mac-dev-setup/dotfiles" --target="$HOME" --delete zsh starship ghostty zed`. Check the repository path first if you cloned it somewhere else. Backed-up originals remain under `~/.local/share/mac-dev-setup/backups/`.
- **Rex cannot install:** check `sw_vers -productVersion`; Rex for macOS requires version 15 or newer.
