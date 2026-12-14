return {
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
      local mc = require("multicursor-nvim")

      mc.setup()

      local map = vim.keymap.set

      -- Select current word, then next occurrence
      map({ "n", "x" }, "<C-n>", function()
        mc.matchAddCursor(1)
      end, { desc = "Multicursor: select next match" })

      -- Skip current occurrence and move to next
      map({ "n", "x" }, "<C-x>", function()
        mc.matchSkipCursor(1)
      end, { desc = "Multicursor: skip match" })

      -- Select every occurrence
      map({ "n", "x" }, "<C-a>", function()
        mc.matchAllAddCursors()
      end, { desc = "Multicursor: select all matches" })

      -- Exit multicursor
      mc.addKeymapLayer(function(layerSet)
        layerSet("n", "<Esc>", function()
          mc.clearCursors()
        end)
      end)
    end,
  },
}
