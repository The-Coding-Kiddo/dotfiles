return {
  { "RRethy/base16-nvim", lazy = false, priority = 1000 },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "moon",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_highlights = function(hl, c)
        hl.NeoTreeNormal = { bg = "none" }
        hl.NeoTreeNormalNC = { bg = "none" }
        hl.NormalFloat = { bg = "none" }
        hl.FloatBorder = { fg = "#7aa2f7", bg = "none" }
        hl.SnacksNormal = { bg = "none" }
        hl.SnacksNormalNC = { bg = "none" }
      end,
    },
  },
  { "catppuccin/nvim", lazy = false, priority = 1000, name = "catppuccin" },
  { "rebelot/kanagawa.nvim", lazy = false, priority = 1000 },
  { "ellisonleao/gruvbox.nvim", lazy = false, priority = 1000 },
  { "EdenEast/nightfox.nvim", lazy = false, priority = 1000 },
  { "rose-pine/neovim", lazy = false, priority = 1000, name = "rose-pine" },
  { "scottmckendry/cyberdream.nvim", lazy = false, priority = 1000 },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "tokyonight" },
  },
}
