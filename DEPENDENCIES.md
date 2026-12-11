# Dependencies

Tested on macOS (Apple Silicon). Everything except Nix is installed with
Homebrew.

## Install

```bash
# Core LazyVim requirements + language toolchains + Nerd Font
brew install neovim git ripgrep fd lazygit tree-sitter-cli gcc make \
  node go python@3.14 rustup cmake ninja nixfmt

brew install --cask font-jetbrains-mono-nerd-font
```

`curl` and `unzip` are also required; macOS ships with both.

### Rust

The Homebrew `rustup` formula is keg-only, so expose it first and then install
the toolchain and LSP server:

```bash
echo 'export PATH="/opt/homebrew/opt/rustup/bin:$PATH"' >> ~/.zshrc
export PATH="/opt/homebrew/opt/rustup/bin:$PATH"

rustup default stable
rustup component add rust-analyzer
```

### Nix (package manager)

The Nix language tooling is installed by Mason and does not need Nix itself:
`rnix-lsp` is used automatically when `nil` is not on `PATH`, and `nixfmt`
comes from Homebrew. To build Nix projects (and to use the more capable `nil`
LSP), install the Nix package manager (this needs `sudo`):

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

After installing Nix, install `nil` from inside Neovim with `:MasonInstall nil`
and it will be preferred over `rnix-lsp`.

## Managed by Mason (no manual install)

On first launch LazyVim/Mason installs the language servers, formatters,
linters and debug adapters listed in `lua/plugins/mason.lua`:

- Nix: `rnix-lsp`, `statix` (`nixfmt` comes from Homebrew)
- Go: `gopls`, `goimports`, `gofumpt`, `golangci-lint`, `delve`
- Python: `pyright`, `ruff`, `debugpy`
- JavaScript/TypeScript: `vtsls`, `prettier`, `eslint-lsp`, `js-debug-adapter`
- Rust: `codelldb` (`rust-analyzer` comes from rustup)
- C/C++: `clangd`, `clang-format`
- CMake: `neocmakelsp`, `cmakelang`, `cmakelint`

## Font

Set your terminal (or GUI client such as Neovide) to:

```
JetBrainsMono Nerd Font
```

Do **not** use a family ending in `Mono` (e.g. `JetBrainsMono Nerd Font Mono`);
those are the single-width variants. The Homebrew cask
`font-jetbrains-mono-nerd-font` provides the correct family.
