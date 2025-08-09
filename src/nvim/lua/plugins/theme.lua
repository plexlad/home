return {
	--  "ellisonleao/gruvbox.nvim",
	--  priority = 1000,
	--  config = function ()
	--    vim.o.background = "dark"
	--    vim.cmd.colorscheme("gruvbox")
	--  end
	--  "neanias/everforest-nvim",
	--  version = false,
	--  lazy = false,
	--  prority = 1000,
	--  config = function()
	--    require("everforest").setup()
	--    vim.cmd.colorscheme("everforest")
	--  end,
--	"maxmx03/solarized.nvim",
--	lazy = false,
--	priority = 1000,
--	--@type solarized.config
--	opts = {},
--	config = function(_, opts)
--		vim.o.termguicolors = true
--		require("solarized").setup(opts)
--		vim.cmd.colorscheme("solarized")
--	end,
  "RedsXDD/neopywal.nvim",
  name = "neopywal",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("neopywal").setup(opts)
    vim.cmd.colorscheme("neopywal")
  end
}
