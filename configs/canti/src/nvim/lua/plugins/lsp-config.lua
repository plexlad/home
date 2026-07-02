return {
	{
		"neovim/nvim-lspconfig",
		event = "VeryLazy",
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local lspconfig = require("lspconfig")

			-- Add config setups here
			vim.lsp.config('lua_ls', { capabilities = capabilities })
			vim.lsp.config('nil_ls', { capabilities = capabilities })
			vim.lsp.config('gopls', { capabilities = capabilities })
      vim.lsp.config('clangd', { capabilities = capabilities })
      vim.lsp.enable('clangd')
			vim.lsp.enable('lua_ls')
			vim.lsp.config('rust_analyzer', {
				settings = {
					["rust-analyzer"] = {
						procMacro = {
							ignored = {
								leptos_macro = {
									-- optional: --
									-- "component",
									"server",
								},
							},
						},
					},
				},
			})
		end,
    keys = {
      { "<leader>h", vim.lsp.buf.hover, mode="n", desc="lsp hover", },
      { "<leader>d", vim.lsp.buf.definition, mode="n", desc="lsp def", },
      { "<leader>ca", vim.lsp.buf.code_action, mode="n", desc="lsp code action", },
    }
	},
}
