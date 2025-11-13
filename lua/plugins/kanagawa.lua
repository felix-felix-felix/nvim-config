return {
    "rebelot/kanagawa.nvim",
    config = function()
        require("kanagawa").setup({
            theme = "dragon",
            transparent = false,
            colors = { palette = {} },
            overrides = function(colors)
                return {}
            end,
        })
    end,
}

