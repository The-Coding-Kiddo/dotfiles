return {
  "andev0x/mdview.nvim",
  build = "npm install",
  ft = "markdown",
  keys = {
    { "<leader>mm", "<cmd>MDView<cr>", desc = "Markdown Preview" },
  },
  config = function()
    require("mdview").setup()
  end,
}
