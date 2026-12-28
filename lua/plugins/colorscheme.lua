-- Space u C открывает список тем с предпросмотром.
-- Чтобы сохранить выбор для следующих запусков, замени название ниже.
local theme = "base16-gruvbox-dark-medium"

return {
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },

  -- LazyVim сам применяет выбранную палитру при запуске.
  {
    "tinted-theming/tinted-nvim",
    lazy = true,
    opts = { apply_scheme_on_startup = false },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = theme } },

  -- Строка состояния использует цвета текущей палитры Base16.
  { "nvim-lualine/lualine.nvim", opts = { options = { theme = "tinted" } } },
}
