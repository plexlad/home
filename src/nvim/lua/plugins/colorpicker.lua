return {
  {
    "uga-rosa/ccc.nvim",
    setup = function()
      local ccc = require("ccc")
      ccc.setup({
        point_char = ">",
        highlighter = {
          auto_enable = true,
          lsp = true,
        },
        inputs = {
          ccc.input.hsl,
          ccc.input.cmyk,
          ccc.input.rgp,
        },
      })
    end,
		keys = {
			{ "<leader>cp", "<cmd>CccPick<cr>" },
		},
  },
}
