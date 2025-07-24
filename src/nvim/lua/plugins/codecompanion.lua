return {
  {
    "olimorris/codecompanion.nvim",
    after = "copilot.lua",
    opts = {
      adapters = {
        copilot = function ()
          return require("codecompanion.adapters").extend("copilot", {})
        end
      },
      strategies = {
        chat = {
          adapter = "copilot"
        },
        inline = {
          adapter = "copilot"
        },
      },
    },
    dependencies = {
      { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
      { "nvim-lua/plenary.nvim" },
      { "zbirenbaum/copilot.lua" },
    },
    keys = {
      { "<leader>cc", "<cmd>CodeCompanionChat<cr>" },
    },
  },
}
