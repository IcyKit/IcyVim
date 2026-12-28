local width = 32

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          -- У Snacks ширина и минимальная ширина панели по умолчанию равны 40.
          layout = { layout = { width = width, min_width = width } },
        },
      },
    },
  },
}
