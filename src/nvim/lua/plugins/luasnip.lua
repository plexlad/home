return {
  {
    "L3MON4D3/LuaSnip",
    event = "InsertEnter",
    dependencies = {
      { "hrsh7th/cmp-nvim-lsp",         event = "InsertEnter" },
      { "saadparwaiz1/cmp_luasnip",     event = "InsertEnter" },
      { "rafamadriz/friendly-snippets", event = "InsertEnter" },
      { "rafamadriz/friendly-snippets", event = "InsertEnter" }, -- Nice vscode style snippets
    },
  },
}
