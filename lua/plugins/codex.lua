return {
  "folke/sidekick.nvim",
  opts = {
    nes = { enabled = false }, -- Используем только терминал, без подсказок Copilot.
    cli = { win = { keys = { hide = { "<C-/>", "hide", mode = "t" } } } },
  },
  keys = {
    { "<leader>a", "", desc = "+Codex", mode = { "n", "x" } },
    {
      "<leader>ac",
      function()
        require("sidekick.cli").toggle("codex")
      end,
      desc = "Toggle Codex",
    },
    {
      "<leader>af",
      function()
        require("sidekick.cli").send({ name = "codex", msg = "{file}" })
      end,
      desc = "Codex: Current File",
    },
    {
      "<leader>av",
      function()
        require("sidekick.cli").send({ name = "codex", msg = "{selection}" })
      end,
      mode = "x",
      desc = "Codex: Selection",
    },
  },
}
