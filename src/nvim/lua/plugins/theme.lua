return {
--  "ellisonleao/gruvbox.nvim",
--  priority = 1000,
--  config = function ()
--    vim.o.background = "dark"
--    vim.cmd("colorscheme gruvbox")
--  end
  "neanias/everforest-nvim",
  version = false,
  lazy = false,
  prority = 1000,
  config = function()
    require("everforest").setup()
    vim.cmd("colorscheme everforest")
  end,
}
