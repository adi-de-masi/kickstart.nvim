vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  {
    src = "https://github.com/olimorris/codecompanion.nvim",
    version = vim.version.range("^19.0.0"),
  },
})

require("codecompanion").setup({
  adapters = {
    http = {
      lmstudio = function()
        return require("codecompanion.adapters").extend("openai_compatible", {
          name = "lmstudio",
          formatted_name = "LM Studio",
          env = {
            url = "http://127.0.0.1:1234",
            chat_url = "/v1/chat/completions",
            api_key = "lm-studio-local",
          },
          schema = {
            model = {
              default = "mlx-community/Qwen3-8B-4bit",
            },
          },
        })
      end,
    },
  },

  interactions = {
    chat = {
      adapter = "lmstudio",
    },
    inline = {
      adapter = "lmstudio",
    },
  },
})

