-- ~/.config/nvim/lua/plugins/astrocore.lua
-- Use from an editor pane. Paths are relative to Neovim's working directory.
local function open_named_file()
  local cwd = vim.fn.getcwd()
  vim.ui.input({ prompt = "Open or create in " .. cwd .. ": ", completion = "file" }, function(name)
    if not name or name:match "^%s*$" then return end
    if name:sub(-1) == "/" then
      vim.notify("Enter a filename after the directory.", vim.log.levels.WARN)
      return
    end
    if name:sub(1, 2) == "~/" then
      name = vim.env.HOME .. name:sub(2)
    elseif name:sub(1, 1) ~= "/" then
      name = vim.fs.joinpath(cwd, name)
    end
    local path = vim.fn.fnamemodify(name, ":p")
    if vim.fn.isdirectory(path) == 1 then
      vim.notify("That path is a directory.", vim.log.levels.WARN)
      return
    end
    local parent = vim.fn.fnamemodify(path, ":h")
    if vim.fn.isdirectory(parent) == 0 then vim.fn.mkdir(parent, "p") end
    -- Pass the path literally, including spaces, % and #. Never force an edit.
    vim.api.nvim_cmd({ cmd = "edit", args = { path }, magic = { file = false, bar = false } }, {})
  end)
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = {
    options = {
      opt = {
        -- Appearance
        number = true,
        relativenumber = true,
        showmode = false,
        cursorline = true,
        signcolumn = "yes",
        wrap = false,
        scrolloff = 5,
        sidescrolloff = 5,

        -- Defaults. Filetype plugins and .editorconfig can override these.
        expandtab = true,
        tabstop = 4,
        shiftwidth = 4,
        softtabstop = -1,
        autoindent = true,

        -- Pane placement and desktop integration
        splitright = true,
        splitbelow = true,
        mouse = "a",
        clipboard = "unnamedplus",

        -- Search ignores case until the query includes a capital letter.
        ignorecase = true,
        smartcase = true,
        incsearch = true,
        undofile = true,
      },
    },
    mappings = {
      n = {
        ["<Leader>N"] = { open_named_file, desc = "Open or create file by path" },
        ["<C-s>"] = { "<Cmd>write<CR>", desc = "Save file" },
      },
      i = {
        ["<C-s>"] = { "<Cmd>write<CR>", desc = "Save file" },
      },
    },
  },
}
