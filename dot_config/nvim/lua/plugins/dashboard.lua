return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    opts.dashboard = opts.dashboard or {}
    opts.dashboard.preset = opts.dashboard.preset or {}

    local keys = opts.dashboard.preset.keys or {}

    local buttons = {
      {
        icon = "󰉋 ",
        key = "p",
        desc = "Open Project",
        action = function()
          Snacks.picker.projects()
        end,
      },
      {
        icon = " ",
        key = "c",
        desc = "Edit Private Configuration",
        action = function()
          Snacks.picker.files({
            cwd = vim.fn.stdpath("config"),
            hidden = true,
            title = "Neovim Configuration",
          })
        end,
      },
      {
        icon = "󰙅 ",
        key = "C",
        desc = "Browse Configuration",
        action = function()
          vim.cmd("Neotree filesystem show left dir="
            .. vim.fn.fnameescape(vim.fn.stdpath("config")))
        end,
      },
      {
        icon = "󰁯 ",
        key = "S",
        desc = "Restore Last Session",
        action = function()
          require("resession").load("Last")
        end,
      },
    }

    -- Replace existing buttons using the same shortcuts.
    for _, button in ipairs(buttons) do
      for i = #keys, 1, -1 do
        if keys[i].key == button.key then
          table.remove(keys, i)
        end
      end
    end

    -- Add our shortcuts at the top of the dashboard.
    for i, button in ipairs(buttons) do
      table.insert(keys, i, button)
    end

    opts.dashboard.preset.keys = keys
  end,
}
