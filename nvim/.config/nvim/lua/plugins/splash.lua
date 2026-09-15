return {
  {
    "Amansingh-afk/milli.nvim",
    lazy = false,
    config = function()
      local choice = require("config.home_choice")
      if choice.kind == "milli" then
        require("milli").snacks({ splash = choice.splash, loop = true })
      end
    end,
  },
}
