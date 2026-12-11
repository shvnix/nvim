# Neovim Configuration

My personal Neovim configuration built with **Lua**, powered by [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager.

## 📁 Directory Structure

```text
nvim/
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    └── plugins/
        ├── autopairs.lua
        ├── completion.lua
        ├── dashboard.lua
        ├── lsp.lua
        ├── nvim-tree.lua
        ├── telescope.lua
        └── treesitter.lua
```

## ⚙️ Installation

### 1. Clone Configuration

Clone this repository into your Neovim configuration directory:

```bash
git clone https://github.com/shvnix/nvim.git ~/.config/nvim
```

### 2. Install lazy.nvim

Clone the lazy.nvim plugin manager:

```bash
git clone --filter=blob:none --branch=stable \
https://github.com/folke/lazy.nvim.git \
~/.local/share/nvim/lazy/lazy.nvim
```

### 3. Install JetBrainsMono Nerd Font

This configuration uses **JetBrainsMono Nerd Font** for icons and proper glyph rendering.

Create the fonts directory:

```bash
mkdir -p ~/.local/share/fonts
```

Download the font:

```bash
cd /tmp

curl -fLo JetBrainsMono.zip \
https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
```

Extract the font:

```bash
unzip -o JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMono
```

Refresh the font cache:

```bash
fc-cache -fv
```

**Important:** Set JetBrainsMono Nerd Font as your terminal font to display icons correctly.

### 4. Launch Neovim

Open Neovim:

```bash
nvim
```

On the first launch, `lazy.nvim` will automatically install the configured plugins.

## 🧩 Plugins

| Plugin Configuration | Purpose |
|---|---|
| `autopairs.lua` | Automatically closes brackets, parentheses, braces, and quotes |
| `completion.lua` | Code completion |
| `dashboard.lua` | Startup dashboard |
| `lsp.lua` | Language Server Protocol |
| `nvim-tree.lua` | File explorer |
| `telescope.lua` | Fuzzy finder and search |
| `treesitter.lua` | Syntax highlighting and code parsing |

## 🔄 Updating Plugins

Open Neovim and run:

```vim
:Lazy sync
```

To update plugins:

```vim
:Lazy update
```

## 📌 Requirements

- [Neovim](https://neovim.io/)
- Git
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- JetBrainsMono Nerd Font
- A terminal with Nerd Font support

## 📄 License

Feel free to explore, use, and customize this configuration for your own workflow.

