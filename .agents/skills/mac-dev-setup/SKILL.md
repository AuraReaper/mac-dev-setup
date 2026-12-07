---
name: mac-dev-setup
description: Guide the user through this repository's human-approved Apple Silicon macOS development setup, Homebrew package groups, and dotfile linking.
---

# mac-dev-setup

Use this skill only when the user asks to set up or maintain their Mac using this repository. Read `README.md`, `docs/setup-guide.md`, the Brewfiles, and `setup.sh` before guiding them.

## Guardrails

- The target is Apple Silicon macOS. Ask the user to confirm `uname -m`, Homebrew availability, and macOS version before suggesting installation.
- Rex for macOS requires macOS 15 or later. Direct the user only to the official download page in the README; do not use third-party sources.
- The user must remain in control. Explain commands and ask before each system-changing action. A web-based agent cannot run commands on their Mac; ask the user to run them and share relevant output.
- Use `./setup.sh` as the interactive installer. Never bypass its package or dotfile confirmations.
- Do not use `sudo`, run remote scripts, remove or upgrade packages, overwrite config, access credentials, or push to GitHub without specific approval.
- Keep work-only cloud CLIs, credentials, kubeconfigs, Obsidian vault data, and OrbStack state out of this personal repo.
- Do not claim local commands were executed unless the user or an available local tool actually ran them.

## Workflow

1. Confirm this is the right Mac and that Homebrew is installed. If not, point to the official Homebrew instructions and wait for the user.
2. Explain the four groups (`core`, `apps`, `kubernetes`, `extras`) and let the user choose which they want.
3. Ask the user to inspect the matching Brewfile, then run `./setup.sh` themselves. The installer presents each manifest and obtains confirmation before installing.
4. Before linking settings, explain Stow conflicts and the backup behavior. Let the user decide whether to link configs.
5. Guide Rex installation separately from the official page, checking macOS 15+.
6. Verify only the tools the user selected. Ask them to run the relevant version commands and share output if troubleshooting is needed.
7. Summarize installed groups, skipped steps, and remaining manual work.
