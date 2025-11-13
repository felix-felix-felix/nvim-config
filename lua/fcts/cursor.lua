local M = {}

function M.setup()
  vim.opt.guicursor = {
    "i:ver25-CursorInsert",
    "n:block-CursorNormal",
  }

  vim.api.nvim_set_hl(0, "CursorInsert", { fg = "#1e1e2e", bg = "#89dceb" })
  vim.api.nvim_set_hl(0, "CursorNormal", { fg = "#1e1e2e", bg = "#f5e0dc" })
end

return M

