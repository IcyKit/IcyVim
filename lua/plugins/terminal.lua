-- В одном проекте каждому режиму нужен свой номер, чтобы Snacks сохранял три независимые сессии.
-- Первый терминал также открывается штатным сочетанием Ctrl+/.
local function terminal(position, id)
  return function()
    Snacks.terminal(nil, { cwd = LazyVim.root(), count = id, win = { position = position } })
  end
end

return {
  { "folke/which-key.nvim", opts = { spec = { { "<leader>t", group = "terminal" } } } },
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>tf", terminal("float", 2), desc = "Floating Terminal" },
      { "<leader>th", terminal("bottom", 1), desc = "Horizontal Terminal" },
      { "<leader>tv", terminal("right", 3), desc = "Vertical Terminal" },
    },
  },
}
