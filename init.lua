-- init.lua
-- Basic settings
vim.o.number = true -- Enable line numbers
--vim.o.relativenumber = true -- Enable relative line numbers
vim.o.tabstop = 2 -- Number of spaces a tab represents
vim.o.softtabstop = 2 -- Number of spaces a tab represents
vim.o.shiftwidth = 2 -- Number of spaces for each indentation
vim.o.expandtab = true -- Convert tabs to spaces
vim.o.smartindent = true -- Automatically indent new lines
vim.o.wrap = true -- Enable line wrapping
vim.opt.cursorline = true -- Highlight the current line
vim.o.termguicolors = true -- Enable 24-bit RGB colors

-- Font 
vim.opt.guifont = "JetBrainsMono Nerd Font:h12"

-- Syntax highlighting and filetype plugins
vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")

-- Leader key
vim.g.mapleader = " " -- Space as the leader key
vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true }) -- Move left
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true }) -- Move down
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true }) -- Move up
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true }) -- Move right
vim.keymap.set("n", "C-c", '"+yy', { desc = "Copy line to system clipboard" })
vim.keymap.set("v", "C-c", '"+y', { desc = "Copy line to system clipboard" })


vim.api.nvim_set_keymap("n", "<Leader>w", ":w<CR>", { noremap = true, silent = true })
--vim.keymap.set('n', 'o', 'o<Esc>', { desc = 'Insert new line below without entering insert mode' })
-- Packer plugin manager setup
local plugins = {}
local opts = {}
require("config.lazy")

local function set_theme(theme_name)
    local theme

    if theme_name then
        if theme_name == "catppuccin" or theme_name == "light" or theme_name == "l" then
            vim.g.catppuccin_flavour = "latte"
            theme = "catppuccin"
        elseif theme_name == "kanagawa" or theme_name == "kanagawa-dragon" or theme_name == "dark" or theme_name == "d" then
            theme = "kanagawa-dragon"
        else
            vim.notify("Unknown theme: " .. theme_name, vim.log.levels.WARN)
            return
        end
    else
        local hour = tonumber(os.date("%H"))
        if hour >= 7 and hour < 19 then
            vim.g.catppuccin_flavour = "latte"
            theme = "catppuccin"
        else
            theme = "kanagawa-dragon"
        end
    end

    vim.cmd("colorscheme " .. theme)
end

set_theme()

local timer = vim.loop.new_timer()
timer:start(0, 3600000, vim.schedule_wrap(function()
    set_theme()
end))

vim.api.nvim_create_user_command("SetTheme", function(opts)
    set_theme(opts.args)
end, {
    nargs = 1,
    complete = function()
        return { "catppuccin", "kanagawa", "kanagawa-dragon" }
    end,
})
-- in your init.lua
vim.opt.guicursor = {
  -- Insert mode: vertical bar, custom highlight group
  "i:ver25-CursorInsert",
  -- Normal mode: block with highlight
  "n:block-CursorNormal",
  -- Visual/Replace/etc: fallback to Cursor
  "v:block-Cursor",
  "r:hor20-Cursor",
}
-- place in init.lua or plugin
vim.api.nvim_create_autocmd("InsertEnter", {
  callback = function()
    vim.cmd [[ set cursorline ]]
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    vim.cmd [[ set nocursorline ]]
  end,
})
vim.keymap.set("n", "<leader>r", function()
  require("fcts.markdown").run_shell_block()
end, { desc = "Run shell block (optionally in tmux session)" })

