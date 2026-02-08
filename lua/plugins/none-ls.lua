return {
  "nvimtools/none-ls.nvim",
  config = function()
    local null_ls = require("null-ls")

    null_ls.setup({
      sources = {
        -- Lua
        null_ls.builtins.formatting.stylua.with({
          command = vim.fn.expand("~/.local/bin/stylua"),
        }),

        -- Shell / KornShell
        null_ls.builtins.formatting.shfmt.with({
          command = vim.fn.expand("~/.local/bin/shfmt"),
          filetypes = { "sh", "ksh" },
        }),

        -- YAML
        null_ls.builtins.formatting.yamlfmt.with({
          command = vim.fn.expand("~/.local/bin/yamlfmt"),
        }),

        null_ls.builtins.completion.spell,
      },
    })

    if vim.fn.executable("perltidy") == 1 then
      null_ls.register({
        name = "perltidy",
        method = null_ls.methods.FORMATTING,
        filetypes = { "perl" },
        generator = null_ls.generator({
          command = vim.fn.expand("~/.local/bin/perltidy"),
          args = { "-q" },
          to_stdin = true,
        }),
      })
    end
  end,
}

