return {
  "nvimtools/none-ls.nvim",
  config = function()
    local null_ls = require("null-ls")

    null_ls.setup({
      sources = {
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.black,
        null_ls.builtins.formatting.isort,
        null_ls.builtins.completion.spell,
        -- Add Prettier for Docker Compose / YAML files
        null_ls.builtins.formatting.prettier.with({
          filetypes = { "yaml" }, -- affects *.yml and *.yaml (including docker-compose)
          extra_args = { "--tab-width", "2" },
        }),
      },
    })

    vim.keymap.set("n", "<leader>gf", function()
      vim.lsp.buf.format({ async = true })
    end, {})
  end,
}

