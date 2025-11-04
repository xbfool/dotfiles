# Dotfiles Management with chezmoi

This directory contains your personal dotfiles managed by **chezmoi**, a dotfile manager for Unix-like systems.

## What is chezmoi?

chezmoi is a tool that:
- Manages dotfiles using Git
- Supports templates for machine-specific configurations
- Handles encryption for sensitive data
- Works across multiple platforms (Linux, macOS, Windows)
- Automatically handles symlinks and file copying

## Structure

```
dotfiles/
├── .chezmoi.toml.tmpl          # chezmoi configuration (OS & machine detection)
├── dot_bashrc.tmpl             # Bash configuration template
├── dot_zshrc.tmpl              # Zsh configuration template
├── dot_gitconfig.tmpl          # Git configuration template
├── dot_config/                 # Application configurations
│   ├── vim/
│   │   └── dot_vimrc
│   └── tmux/
├── .chezmoiscripts/            # One-time setup scripts
│   └── run_once_install-packages.sh
└── README.md                    # This file
```

## Installation

### Quick Start

```bash
# Install chezmoi and apply configurations
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply <github-username>
```

### Manual Installation

```bash
# 1. Install chezmoi
sh -c "$(curl -fsLS get.chezmoi.io)"

# 2. Clone and apply dotfiles
chezmoi init --apply git@github.com:<username>/dotfiles.git
```

## Configuration

### Machine Type Detection

The `.chezmoi.toml.tmpl` file automatically detects:
- **Operating System**: macOS, Linux, or Windows
- **Machine Type**: work, personal, or unknown (based on hostname)
- **User Email**: Different email for work vs personal machines

To set your machine type, ensure your hostname contains "work" or "personal", or edit `.chezmoi.toml.tmpl` directly.

### Templates

Configuration files use Chezmoi's template syntax:

```bash
# Conditionally include content based on OS
{{ if eq .os "macos" }}
# macOS-specific config
{{ else if eq .os "linux" }}
# Linux-specific config
{{ end }}

# Use machine type
{{ if eq .machine_type "work" }}
# Work machine config
{{ end }}
```

## Daily Usage

### View changes before applying
```bash
chezmoi diff
```

### Apply changes
```bash
chezmoi apply
```

### Edit a dotfile
```bash
chezmoi edit ~/.bashrc
```

### Commit changes
```bash
chezmoi cd
git add -A
git commit -m "Update bashrc"
git push
```

### Update on another machine
```bash
chezmoi update
```

## Sensitive Data Management

For sensitive information (API keys, tokens, passwords):

1. **Environment Variables** (Recommended)
   - Store in `~/.local/secrets/.env.common` (encrypted in chezmoi)
   - Load in shell config with `source ~/.local/secrets/.env.common`

2. **chezmoi Encryption**
   - Encrypt files with Age or GPG
   - Configure in `.chezmoi.toml.tmpl`

3. **Password Manager Integration**
   - Use templates to pull secrets from 1Password, Bitwarden, etc.

## Cross-Platform Setup

### macOS
```bash
# Install Homebrew first
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Then initialize chezmoi
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply <username>
```

### Linux
```bash
# Update package manager
sudo apt update  # Debian/Ubuntu

# Install chezmoi and apply
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply <username>
```

### Windows (WSL2)
```bash
# Inside WSL
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply <username>
```

## Troubleshooting

### Check what changed
```bash
chezmoi status
```

### Verify your machine is detected correctly
```bash
chezmoi data
```

### Revert recent changes
```bash
# Discard all changes
chezmoi revert

# Or cherry-pick with diff
chezmoi diff
chezmoi apply
```

### Update chezmoi itself
```bash
chezmoi upgrade
```

## Adding New Dotfiles

1. **Add the file to chezmoi**:
   ```bash
   chezmoi add ~/.bashrc
   ```

2. **Edit if needed**:
   ```bash
   chezmoi edit ~/.bashrc
   ```

3. **Commit and push**:
   ```bash
   chezmoi cd && git add -A && git commit -m "Add bashrc" && git push
   ```

## Resources

- [Official chezmoi docs](https://www.chezmoi.io/)
- [chezmoi GitHub](https://github.com/twpayne/chezmoi)
- [Template syntax](https://www.chezmoi.io/reference/templates/)
- [Data types reference](https://www.chezmoi.io/reference/data/)

## License

Add your license information here.
