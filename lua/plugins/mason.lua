-- Make sure the language tooling used by the extras above is installed.
-- LSP servers and DAP adapters are also auto-installed by LazyVim on demand;
-- this list keeps formatters/linters ready as well.
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- Nix (nixfmt comes from Homebrew; nil needs the Nix package manager)
        "rnix-lsp",
        "statix",
        -- Go
        "gopls",
        "goimports",
        "gofumpt",
        "golangci-lint",
        "delve",
        -- Python
        "pyright",
        "ruff",
        "debugpy",
        -- JavaScript / TypeScript
        "vtsls",
        "prettier",
        "eslint-lsp",
        "js-debug-adapter",
        -- Rust (rust-analyzer comes from rustup)
        "codelldb",
        -- C / C++
        "clangd",
        "clang-format",
        -- CMake
        "neocmakelsp",
        "cmakelang",
        "cmakelint",
      },
    },
  },
}
