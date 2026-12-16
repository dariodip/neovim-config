-- lua/plugins/neo-tree.lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    window = {
      mappings = {
        ["Y"] = {
          function(state)
            local node = state.tree:get_node()
            local path = node.path or node:get_id()
            vim.fn.setreg("+", path, "c")
          end,
          desc = "Copy Full Path to Clipboard",
        },
      },
    },
  },
}
