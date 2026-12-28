return {
  "AstroNvim/astrocore",
  opts = {
    mappings = {
      n = {
        ["<Leader>td"] = {
          function()
            if vim.fn.executable("lazydocker") == 0 then
              vim.notify("LazyDocker is not installed", vim.log.levels.ERROR)
              return
            end

            Snacks.terminal.toggle("lazydocker", {
              cwd = vim.fn.getcwd(),
              win = {
                position = "float",
                width = 0.95,
                height = 0.95,
                border = "rounded",
              },
            })
          end,
          desc = "Toggle LazyDocker",
        },
      },
    },
  },
}
