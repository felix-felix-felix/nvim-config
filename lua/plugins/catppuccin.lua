return {
    "catppuccin/nvim",
    name = "catppuccin",
    config = function()
        require("catppuccin").setup({
            flavour = "latte", -- Default is light mode
            integrations = {
                treesitter = true,
                lsp_trouble = true,
                telescope = true,
                native_lsp = {
                    enabled = true,
                },
            },
        })
    end,
}

