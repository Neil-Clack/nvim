# Neovim / LazyVim configuration

A minimal [LazyVim](https://www.lazyvim.org/) setup with language support for:

- Nix
- Go
- Python
- JavaScript / TypeScript
- Rust
- C / C++
- CMake

## Layout

```
init.lua               -- bootstraps lazy.nvim
lua/config/            -- options, keymaps, autocmds, lazy.nvim setup
lua/plugins/extras.lua -- enabled LazyVim language extras
lua/plugins/mason.lua  -- tools Mason installs on first launch
DEPENDENCIES.md        -- install commands
```

## Install

See [DEPENDENCIES.md](DEPENDENCIES.md). Then start Neovim and wait for
lazy.nvim and Mason to finish installing plugins and tools.

## Make it your own repository

This directory was cloned from the LazyVim starter with its `.git` removed:

```bash
cd ~/.config/nvim
git init
git add .
git commit -m "Initial LazyVim config"
```

## Font

Use `JetBrainsMono Nerd Font` in your terminal/GUI client (not the variant
ending in `Mono`).
