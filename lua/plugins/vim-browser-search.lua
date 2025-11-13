return {
  'voldikss/vim-browser-search',
  config = function()
    vim.api.nvim_set_keymap('n', '<Leader>s', '<Plug>SearchNormal', { silent = true })
    vim.api.nvim_set_keymap('v', '<Leader>s', '<Plug>SearchVisual', { silent = true })
  end
}

