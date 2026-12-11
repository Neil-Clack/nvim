-- LazyVim language extras
-- https://www.lazyvim.org/extras
return {
  { import = "lazyvim.plugins.extras.lang.clangd" }, -- C / C++
  { import = "lazyvim.plugins.extras.lang.cmake" },
  { import = "lazyvim.plugins.extras.lang.go" },
  { import = "lazyvim.plugins.extras.lang.nix" },
  { import = "lazyvim.plugins.extras.lang.python" },
  { import = "lazyvim.plugins.extras.lang.rust" },
  { import = "lazyvim.plugins.extras.lang.typescript" }, -- JavaScript / TypeScript

  -- Use nil when the Nix package manager is available, otherwise fall back to
  -- rnix-lsp (installed by Mason) so Nix files still get an LSP.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = { enabled = vim.fn.executable("nil") == 1 },
        rnix = { enabled = vim.fn.executable("nil") == 0 },
      },
    },
  },
}
