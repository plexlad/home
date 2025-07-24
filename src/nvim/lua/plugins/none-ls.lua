local null_ls = require("null-ls")

return {
	"nvimtools/none-ls.nvim",
	opts = {
		sources = {
			-- Adjust this for formatting
      -- Builtin completion sources here v
      -- https://github.com/nvimtools/none-ls.nvim/blob/main/doc/BUILTINS.md
			null_ls.builtins.formatting.stylua,
			null_ls.builtins.formatting.gofmt,
		},
	},
	keys = {
		{
			"<leader>gf",
			vim.lsp.buf.format,
			mode = "n",
			desc = "Format with LSP",
		},
	},
}
