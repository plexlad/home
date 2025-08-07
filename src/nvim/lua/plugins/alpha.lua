return {
  "goolord/alpha-nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },

  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.startify")
    math.randomseed(os.time() + vim.loop.hrtime())

    local function random_quote()
      local quotes = {
        {
          "Nothing can happen until you swing the bat.",
          "- Haruko",
        },
        {
          "It takes an idiot to do cool things. That's why it's cool.",
          "- Haruko",
        },
        {
          "It's a God that only I can see.",
          "A black winged angel that came down from the heavens just for me.",
          "- Mamimi",
        },
        {
          "We'll do the rest when you get back.",
          "- Misato",
        },
        {
          "As long the Earth, Sun, and Moon exist, everything will be alright.",
          "- Yui Akari",
        },
        {
          "Why don't you just try smiling?",
          "- Shinji Akari",
        },
      }
      return quotes[math.random(#quotes)]
    end

    local dashboard_config = {
      layout = {
        { type = "padding", val = 2 },
        {
          type = "text",
          val = {
            "            __           __",
            "           /  >》, -―‐‐＜  }",
            "         ./   /,≠´      ヽ.",
            "        /    〃    ／}  丿ハ",
            "      ./     i{l|／  ﾉ／ }  }",
            "     /       瓜イ＞  ´＜ ,:ﾉ",
            "   ./      |ﾉﾍ.{､  (_ﾌ_ノﾉイ＿",
            "   |       |／}｀ｽ /          /",
            ".  |      |(_:::つ/ ThinkPad /  neovim!",
            ".￣￣￣￣￣￣￣＼/＿＿＿＿＿/￣￣￣￣￣",
          },
          opts = {
            position = "center",
            hl = "Conditional",
          },
        },
        { type = "padding", val = 2 },
        {
          type = "text",
          val = random_quote(),
          opts = {
            position = "center",
            hl = "Comment",
          },
        },
      },
    }

    alpha.setup(dashboard_config)
  end,
}
