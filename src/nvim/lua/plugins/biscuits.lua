return {
  'code-biscuits/nvim-biscuits',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
  },
  config = function ()
    require('nvim-biscuits').setup({
      cursor_line_only = true,
      default_config = {
        prefix_string = "-> "
      },
    })
  end
}
