return {
  "sudo-tee/opencode.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",

    {
      "MeanderingProgrammer/render-markdown.nvim",
      opts = {
        anti_conceal = {
          enabled = false,
        },
        file_types = { "markdown", "opencode_output" },
      },
      ft = { "markdown", "opencode_output" },
    },

    -- completion
    "saghen/blink.cmp",

    -- picker
    "folke/snacks.nvim",
  },

  config = function()
    require("opencode").setup({
      preferred_picker = "snacks",
      preferred_completion = "blink",

      keymap = {
        editor = {
          ["<leader>ai"] = { "toggle" },
          ["<leader>an"] = { "open_input" },
          ["<leader>ao"] = { "open_output" },
          ["<leader>ac"] = { "close" },
          ["<leader>as"] = { "select_session" },
        },
      },
    })
  end,
}
