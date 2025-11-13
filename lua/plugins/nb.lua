return {
  "kiyoon/jupynium.nvim",
  build = "pip3 install --user .",
  build = "conda run --no-capture-output -n jupynium pip install .",
--  build = "rcarriga/nvim-notify",   -- optional
--  build = "stevearc/dressing.nvim",
}
