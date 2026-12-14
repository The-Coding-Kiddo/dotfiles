return {
  "mistweaverco/kulala.nvim",
  -- Lazy-load the plugin so it only consumes memory when opening API test files
  ft = { "http", "rest" },
  keys = {
    -- 1. Run only the single request under your cursor
    {
      "<Leader>r",
      function() require("kulala").run() end, 
      desc = "Run Current Request" 
    },
    -- 2. Run ALL requests in the file sequentially
    {
      "<Leader>ra",
      function() require("kulala").run_all() end, 
      desc = "Run All Requests" 
    },
    -- 3. Safely open the environment selection menu
    {
      "<Leader>re",
      function() require("kulala").set_env() end, 
      desc = "Select Environment" 
    }
  },
  config = function()
    require("kulala").setup({
      -- Opens responses in a clean floating window instead of splitting your screen
      display_mode = "float",
      -- Automatically indents and formats JSON data beautifully
      format_on_output = true,
    })
  end
}




-- return {

--   "mistweaverco/kulala.nvim",
--   -- Only load the plugin when opening API test files (Lazy-loading)
--   ft = { "http", "rest" },
--   keys = {
--     -- Safe from overwriting native Vim keys like Replace mode
--     { "<Leader>r", "<cmd>lua require('kulala').run()<cr>", desc = "Run Current Request" },
--     { "<Leader>ra", "<cmd>lua require('kulala').run_all()<cr>", desc = "Run All Requests" },
--     { "<Leader>re", "<cmd>lua require('kulala').select_env()<cr>", desc = "Select Environment" }
--   },
--   config = function()
--     require("kulala").setup({
--       display_mode = "float", -- Keeps your windows clear and empty
--       format_on_output = true, -- Auto-indents JSON data cleanly
--     })
--   end
-- }


-- return {
--   "mistweaverco/kulala.nvim",
--   config = function()
--     require("kulala").setup({
--       -- Opens responses in a clean floating window instead of splitting your screen
--       display_mode = "float", 
--       -- Automatically formats JSON responses beautifully
--       format_on_output = true, 
--     })
--     -- Clean, single-key trigger to run the request under your cursor
--     vim.keymap.set("n", "<Leader>r", function()
--       require("kulala").run()
--     end, { desc = "Run HTTP Request" })
--   end
-- }

