-- Use nil when the Nix package manager is available, otherwise fall back to
-- rnix-lsp (installed by Mason) so Nix files still get an LSP.
return {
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
