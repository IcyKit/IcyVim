-- Штатные плагины LazyVim, которые мы не используем.
-- Чтобы вернуть плагин, убери его строку и перезапусти Neovim.
return {
  { "folke/persistence.nvim", enabled = false }, -- Начинаем с одного файла
  { "folke/todo-comments.nvim", enabled = false }, -- Обычный поиск по тексту
  { "folke/ts-comments.nvim", enabled = false }, -- Для Go хватает встроенных gc и gcc
  { "windwp/nvim-ts-autotag", enabled = false }, -- Автозакрытие HTML-тегов

  -- Убираем готовые шаблоны и их источник из меню автодополнения.
  -- Подсказки языкового сервера, пути и слова из открытых файлов остаются.
  { "rafamadriz/friendly-snippets", enabled = false },
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      opts.sources.default = vim.tbl_filter(function(source)
        return source ~= "snippets"
      end, opts.sources.default)
    end,
  },
}
