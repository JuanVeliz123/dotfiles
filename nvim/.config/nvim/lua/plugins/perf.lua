-- performance tweaks: turn off animations/extra work that make editing feel slow
return {
  {
    "folke/snacks.nvim",
    opts = {
      scroll = { enabled = false },
      words = { enabled = false },
      indent = { animate = { enabled = false } },
    },
  },
}
