return {
  {
    "folke/snacks.nvim",
    -- milli.nvim must be in the runtimepath before the opts function runs
    -- so we can load the animation's first frame as the header anchor.
    dependencies = { "Amansingh-afk/milli.nvim" },
    opts = function(_, opts)
      local choice = require("config.home_choice")
      local header
      if choice.kind == "pokemon" then
        header = table.concat(choice.pokemon, "\n")
      else
        -- milli.load resolves both bundled and :MilliInstall'd splashes
        -- (a plain require only finds the bundled ones).
        local ok, data = pcall(require("milli").load, { splash = choice.splash })
        local frame1 = (ok and data and data.frames and data.frames[1]) or {}
        header = table.concat(frame1, "\n")
      end
      opts.dashboard = opts.dashboard or {}
      opts.dashboard.preset = opts.dashboard.preset or {}
      opts.dashboard.preset.header = header
      return opts
    end,
  },
}
