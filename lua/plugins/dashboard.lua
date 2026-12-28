local header = table.concat({
  " ▄████  ▄████▄ ██  ██ ███  ██ ▄████▄ ██ ▄█▀ ▄████▄ ████▄ ",
  "██  ▄▄▄ ██  ██ ██▄▄██ ██ ▀▄██ ██  ██ ████   ██  ██ ██  ██",
  " ▀███▀  ▀████▀  ▀██▀  ██   ██ ▀████▀ ██ ▀█▄ ▀████▀ ████▀ ",
}, "\n")

return {
  "folke/snacks.nvim",
  opts = { dashboard = { preset = { header = header } } },
}
