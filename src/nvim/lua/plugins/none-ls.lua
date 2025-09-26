return {
  "nvimtools/none-ls.nvim",
  event = "VeryLazy",
  config = function()
    require("null-ls").setup({
      sources = {
        -- Adjust this for formatting
        -- Builtin completion sources here v
        -- https://github.com/nvimtools/none-ls.nvim/blob/main/doc/BUILTINS.md
        require("null-ls").builtins.formatting.stylua,
        require("null-ls").builtins.formatting.gofmt,
        require("null-ls").builtins.formatting.alejandra,
        require("null-ls").builtins.formatting.prettier,
      },
    })
  end,
  keys = {
    {
      "<leader>gf",
      vim.lsp.buf.format,
      mode = "n",
      desc = "Format with LSP",
    },
  },
}
