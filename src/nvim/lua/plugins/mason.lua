return {
	{
		"mason-org/mason.nvim",
    event = "VeryLazy",
    opts = {
      log_level = vim.log.levels.DEBUG,
    },
	},
	{
		"mason-org/mason-lspconfig.nvim",
    event = "VeryLazy",
    opts = {},
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
	},
}
