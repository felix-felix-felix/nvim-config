return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- make sure this is also listed here
    "MunifTanjim/nui.nvim",
  },
  opts = {
    default_component_configs = {
      icon = {
        folder_closed = "",
        folder_open = "",
        folder_empty = "",
        default = "",
      },
    },
    filesystem = {
      filtered_items = {
        visible = true,
        show_hidden_count = true,
        hide_dotfiles = false,
        hide_gitignored = false,
      },
    },
  },
  config = function()
    local map = vim.keymap.set
    map("n", "<C-n>", ":Neotree filesystem reveal left<CR>", { silent = true })
    map("n", "<leader>bf", ":Neotree buffers reveal float<CR>", { silent = true })
    map("n", "<leader>i", ":Neotree filesystem reveal float<CR>", { silent = true })
    map("n", "<leader>I", ":Neotree filesystem reveal left<CR>", { silent = true })
    map("n", "<leader>hs", ":Neotree action=open_split<CR>", { silent = true })
    map("n", "<leader>vs", ":Neotree action=open_vsplit<CR>", { silent = true })
  end,
}

