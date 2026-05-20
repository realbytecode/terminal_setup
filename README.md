# Dev Setup

Portable dev environment: **Zellij + Neovim** with the Aubergine dark theme.

- **Linux** (Ubuntu): Kitty → Zellij → Neovim
- **WSL** (Windows): WezTerm → Zellij → Neovim

---

## Structure

```
dev_setup/
├── shared/          # Identical on both platforms
│   ├── .zshrc
│   └── nvim/        # Drop into ~/.config/nvim/
├── linux/
│   ├── kitty.conf   # Drop into ~/.config/kitty/
│   └── zellij/      # Drop into ~/.config/zellij/
├── wsl/
│   ├── wezterm.lua  # Drop into ~/.config/wezterm/
│   └── zellij/      # Drop into ~/.config/zellij/
└── shortcuts.md     # Quick reference
```

---

## Prerequisites

### Both platforms
```bash
# Homebrew (Linux / WSL)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Core tools
brew install neovim zellij zsh fzf zoxide atuin fd bat carapace tree-sitter-cli
brew install zsh-syntax-highlighting zsh-autosuggestions
brew install gnu-coreutils   # provides gls

# Node (for LSP servers)
brew install node
```

### Linux only
```bash
sudo apt install xclip        # clipboard support in zellij
brew install --cask font-iosevka-term-nerd-font
fc-cache -f
```

### WSL only
```bash
# win32yank for clipboard (run in WSL)
curl -sLo /tmp/win32yank.zip https://github.com/equalsraf/win32yank/releases/latest/download/win32yank-x64.zip
unzip /tmp/win32yank.zip -d /tmp/win32yank
sudo cp /tmp/win32yank/win32yank.exe /usr/local/bin/

# Font: install IosevkaTerm Nerd Font on WINDOWS (not WSL)
# Download from https://www.nerdfonts.com → install via Windows font manager
```

---

## Install — Linux

```bash
# 1. Shell
cp dev_setup/shared/.zshrc ~/.zshrc

# 2. Neovim
cp -r dev_setup/shared/nvim/* ~/.config/nvim/
# Then open nvim and run :Lazy sync

# 3. Kitty
cp dev_setup/linux/kitty.conf ~/.config/kitty/kitty.conf

# 4. Zellij
mkdir -p ~/.config/zellij/layouts
cp dev_setup/linux/zellij/config.kdl ~/.config/zellij/config.kdl
cp dev_setup/linux/zellij/layouts/work_aubergine.kdl ~/.config/zellij/layouts/
```

---

## Install — WSL

```bash
# 1. Shell (same as Linux)
cp dev_setup/shared/.zshrc ~/.zshrc

# 2. Neovim (same as Linux)
cp -r dev_setup/shared/nvim/* ~/.config/nvim/
# Then open nvim and run :Lazy sync

# 3. WezTerm (run on Windows side, not WSL)
# Copy wsl/wezterm.lua → C:\Users\<you>\.config\wezterm\wezterm.lua

# 4. Zellij
mkdir -p ~/.config/zellij/layouts
cp dev_setup/wsl/zellij/config.kdl ~/.config/zellij/config.kdl
cp dev_setup/wsl/zellij/layouts/work_aubergine.kdl ~/.config/zellij/layouts/
```

---

## Daily usage

```bash
zellij                              # start session
zellij -s myproject                 # named session
zellij attach                       # resume last session
zellij list-sessions                # all sessions
zellij action rename-session <name> # rename current session

nvim .                              # open editor in current folder
# Space qs  → restore nvim session for this folder
```

See `shortcuts.md` for all keybindings.
