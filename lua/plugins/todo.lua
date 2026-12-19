return {
  dir = vim.fn.stdpath("config"),
  name = "todo",
  config = function()
    require("todo").setup()
  end,
}
