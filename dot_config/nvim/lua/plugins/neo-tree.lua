---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    close_if_last_window = true,
    enable_git_status = true,
    enable_diagnostics = true,

    window = {
      position = "left",
      width = 32,
    },

    filesystem = {
      hijack_netrw_behavior = "open_default",

      follow_current_file = {
        enabled = true,
      },

      use_libuv_file_watcher = true,

      filtered_items = {
        visible = false,
        hide_dotfiles = false,
        hide_gitignored = true,
        never_show = {
          ".git",
          ".DS_Store",
        },
      },
    },

    source_selector = {
      winbar = true,
      statusline = false,
      sources = {
        { source = "filesystem", display_name = " Files " },
        { source = "buffers", display_name = " Buffers " },
        { source = "git_status", display_name = " Git " },
      },
    },
  },
}
