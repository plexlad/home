return {
  "nvimtools/none-ls.nvim",
  event = "VeryLazy",
  config = function()
    local null = require("null-ls")
    null.setup({
      sources = {
        -- Adjust this for formatting
        -- Builtin completion sources here v
        -- https://github.com/nvimtools/none-ls.nvim/blob/main/doc/BUILTINS.md
        null.builtins.formatting.stylua,
        null.builtins.formatting.gofmt,
        null.builtins.formatting.alejandra,
        null.builtins.formatting.prettier,
        null.builtins.formatting.typstyle,
        null.builtins.formatting.clangd_format,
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
