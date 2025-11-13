return {
  "nvim-tree/nvim-web-devicons",
  config = function()
    require("nvim-web-devicons").setup({
      override = {
        default_icon = {
          icon = "",
          color = "#6d8086",
          name = "Default",
        },
      },
      default = true,
    })
  end,
}

