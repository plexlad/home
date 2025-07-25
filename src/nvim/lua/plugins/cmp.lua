return {
	{
		-- The actual completion engine
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")
			require("luasnip.loaders.from_vscode").lazy_load()

			cmp.setup({
				formatting = {
					format = require("lspkind").cmp_format({
						mode = "symbol", -- show both symbol and text
						maxwidth = {
							menu = 50,
							abbr = 50,
						}, -- prevent the popup from showing more than provided characters
						ellipsis_char = "...", -- when popup is longer than maxwidth, the text is truncated and ends with an ellipsis
						show_labelDetails = true,
						before = function(entry, vim_item)
							return vim_item
						end,
					}),
				},
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					-- Supertab functionality
					["<CR>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							if luasnip.expandable() then
								luasnip.expand()
							else
								cmp.confirm({ select = false })
							end
						else
							fallback()
						end
					end),
					["<Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						elseif luasnip.locally_jumpable(1) then
							luasnip.jump(1)
						else
							fallback()
						end
					end, { "i", "s" }),
					["<S-Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						elseif luasnip.locally_jumpable(-1) then
							luasnip.jump(-1)
						else
							fallback()
						end
					end, { "i", "s" }),
					["<C-k>"] = cmp.mapping.scroll_docs(4),
					["<C-j>"] = cmp.mapping.scroll_docs(-4),
					["<C-Space"] = cmp.mapping.complete(),
					["<C-e"] = cmp.mapping.abort(),
				}),
				sources = cmp.config.sources({
					{ name = "copilot" },
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
				}, {
					{ name = "buffer" },
				}),
			})

			-- Used for custom lsp configuration
			--      -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
			--      require('lspconfig')['<YOUR_LSP_SERVER>'].setup {
			--        capabilities = capabilities
			--      }
			-- Adding omnisharp support
		end,
		dependencies = {
			"onsails/lspkind.nvim",
		},
	},
}
