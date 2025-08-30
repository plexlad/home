return {
  {
    "uga-rosa/ccc.nvim",
    opts = {
      point_char = ">",
      highlighter = {
        auto_enable = true,
        lsp = true,
      },
    },
		keys = {
			{ "<leader>cp", "<cmd>CccPick<cr>" },
		},
  },
}
