return {
	{
		"olimorris/codecompanion.nvim",
		after = "copilot.lua",
		event = "InsertEnter",
		opts = {
      extensions = {
        history = {
          keymap = "<leader>ch",
          save_chat_keymap = "<leader>cs",
          auto_save = true,
          enabled = true,
          max_length = 1000,
          persist = true,
          picker = "telescope",
          picker_keymaps = {
            rename = "r",
            delete = "d",
          },
          auto_generate_title = true,
        },
      },
			adapters = {
				copilot = function()
					return require("codecompanion.adapters").extend("copilot", {})
				end,
			},
			strategies = {
				chat = {
					adapter = "copilot",
				},
				inline = {
					adapter = "copilot",
				},
			},
		},
		dependencies = {
			{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
			{ "nvim-lua/plenary.nvim" },
			{ "zbirenbaum/copilot.lua" },
      { "ravitemer/codecompanion-history.nvim" },
		},
		keys = {
			{ "<leader>cc", "<cmd>CodeCompanionChat<cr>" },
			{ "<leader>ch", "<cmd>CodeCompanionHistory<cr>" },
		},
	},
}
