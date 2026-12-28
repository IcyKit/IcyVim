return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        -- Отключение подсказок названий аргументов
        enabled = false,
      },
      servers = {
        gopls = {
          settings = {
            gopls = {
              analyses = {
                ST1000 = false,
              },
            },
          },
        },
      },
    },
  },
}
