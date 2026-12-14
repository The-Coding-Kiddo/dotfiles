return {
  "azratul/live-share.nvim",
  config = function()
    require("live-share").setup({
      -- All settings are optional
      username = "Abduaziz Ali", -- Displays next to your remote cursor
      service = "serveo.net", -- Tunneling service: serveo.net, localhost.run, or ngrok
      log_level = "info", -- "debug", "info", "warn", "error"
    })
  end,
}
