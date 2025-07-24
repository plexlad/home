return {
	{
		"mason-org/mason.nvim",
    opts = {
      log_level = vim.log.levels.DEBUG,
    },
	},
	{
		"mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
	},
}
