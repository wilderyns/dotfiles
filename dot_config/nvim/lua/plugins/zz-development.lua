-- ~/.config/nvim/lua/plugins/zz-development.lua
-- Loaded after the template files. Keep existing AstroLSP and Mason specs.
local root = vim.env.NODE_TOOLS_HOME or vim.fn.expand("~/.local/share/node-tools")
local prettier = root .. "/node_modules/.bin/prettier"
local plugins = {
  php = "@prettier/plugin-php",

  svelte = "prettier-plugin-svelte",
}
local resolved = {}
local function plugin_path(pkg)
  if resolved[pkg] then return resolved[pkg] end
  -- Resolve from the shared installation even when the project lives elsewhere.
  local js = [[
    import {fileURLToPath} from 'node:url';
    console.log(fileURLToPath(import.meta.resolve(process.argv[1])));
  ]]
  local r = vim.system({ "node", "--input-type=module", "-e", js, pkg },
    { cwd = root, text = true }):wait(2500)
  if r.code ~= 0 then error("Cannot resolve " .. pkg .. " in " .. root .. ": " .. (r.stderr or "")) end
  resolved[pkg] = vim.trim(r.stdout)
  return resolved[pkg]
end

-- name, executable, relevant Neovim filetypes
local servers = {
  { "gopls", "gopls", { "go", "gomod", "gowork", "gotmpl" } },
  { "intelephense", "intelephense", { "php" } },
  { "twiggy_language_server", "twiggy-language-server", { "twig" } },
  { "sqls", "sqls", { "sql", "pgsql" } },
  { "pyright", "pyright-langserver", { "python" } },
  { "ts_ls", "typescript-language-server", { "javascript", "javascriptreact", "typescript", "typescriptreact" } },
  { "svelte", "svelteserver", { "svelte" } },
  { "html", "vscode-html-language-server", { "html" } },
  { "cssls", "vscode-css-language-server", { "css", "scss", "less" } },
  { "jsonls", "vscode-json-language-server", { "json", "jsonc" } },
  { "yamlls", "yaml-language-server", { "yaml" } },
  { "bashls", "bash-language-server", { "sh", "bash" } },
  { "lua_ls", "lua-language-server", { "lua" } },
}
local by_ft = {
  twig = { "twig_djlint" },
  go = { "gofmt" }, python = { "black" }, lua = { "stylua" },
  sql = { "project_pgformat" }, pgsql = { "project_pgformat" },
  sh = { "shfmt" }, bash = { "shfmt" },
}
for _, ft in ipairs({
  "php", "svelte", "javascript", "javascriptreact", "typescript",
  "typescriptreact", "css", "scss", "less", "html", "json", "jsonc", "yaml",
}) do
  by_ft[ft] = { "shared_prettier" }
end

local function check()
  local ft = vim.bo.filetype
  local lines = { "Filetype: " .. ft, "Language servers (* expected for this file)" }
  for _, row in ipairs(servers) do
    local path = vim.fn.exepath(row[2])
    local mark = vim.tbl_contains(row[3], ft) and "* " or "  "
    table.insert(lines, mark .. row[1] .. "  " .. (path ~= "" and path or "MISSING: " .. row[2]))
  end
  local active = {}
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    table.insert(active, client.name .. (client.initialized and "" or " (starting)"))
  end
  table.insert(lines, "Attached here: " .. (#active > 0 and table.concat(active, ", ") or "none"))
  local formatters = require("conform").list_formatters(0)
  if #formatters == 0 then table.insert(lines, "No Conform formatter for this file") end
  for _, f in ipairs(formatters) do
    table.insert(lines, f.name .. ": " .. (f.available and "available" or (f.available_msg or "missing")))
  end
  if plugins[ft] then
    local ok, result = pcall(plugin_path, plugins[ft])
    table.insert(lines, (ok and "Plugin: " or "Error: ") .. tostring(result))
  end
  if by_ft[ft] then
    table.insert(lines, "Format on save: " .. (vim.b.disable_autoformat and "off" or "on"))
  end
  vim.api.nvim_echo({ { table.concat(lines, "\n") } }, true, {})
end

return {
  {
    "AstroNvim/astrolsp",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      for _, row in ipairs(servers) do
        if vim.fn.executable(row[2]) == 1 and not vim.tbl_contains(opts.servers, row[1]) then
          table.insert(opts.servers, row[1])
        end
      end
      -- While formatting these filetypes with Conform, preserve other save rules.
      opts.formatting = opts.formatting or {}
      local save = opts.formatting.format_on_save
      if save == false then return end
      if type(save) ~= "table" then save = { enabled = true } end
      if save.allow_filetypes then
        save.allow_filetypes = vim.tbl_filter(function(ft) return not by_ft[ft] end, save.allow_filetypes)
        if #save.allow_filetypes == 0 then save.enabled = false end
      end
      save.ignore_filetypes = save.ignore_filetypes or {}
      for ft in pairs(by_ft) do
        if not vim.tbl_contains(save.ignore_filetypes, ft) then table.insert(save.ignore_filetypes, ft) end
      end
      opts.formatting.format_on_save = save
    end,
  },
  {
    "stevearc/conform.nvim",
    lazy = false,
    opts = {
      formatters_by_ft = by_ft,
      formatters = {
        twig_djlint = {
          command = "djlint",
          stdin = true,
          args = {
            "--profile=jinja",
            "--indent=4",
            "--max-line-length=120",
            "--max-attribute-length=120",
            "--quote-style=single",
            "--preserve-blank-lines",
            "--reformat",
            "-",
          },
        },
        shared_prettier = {
          command = prettier,
          stdin = true,

          -- Resolve plugins from the shared Node tools installation.
          cwd = function()
            return root
          end,

          args = function(_, ctx)
            local ft = vim.bo[ctx.buf].filetype
            local args = { "--stdin-filepath", ctx.filename }

            -- Preserve project-specific ignore rules.
            local project = vim.fs.root(ctx.filename, {
              ".prettierrc",
              "package.json",
              ".git",
            })

            if project then
              for _, name in ipairs({ ".gitignore", ".prettierignore" }) do
                local path = vim.fs.joinpath(project, name)
                if vim.fn.filereadable(path) == 1 then
                  vim.list_extend(args, { "--ignore-path", path })
                end
              end
            end

            if plugins[ft] then vim.list_extend(args, { "--plugin", plugin_path(plugins[ft]) }) end
            if ft == "php" then
              vim.list_extend(args, { "--tab-width", "4" })
            end
            return args
          end,
        },
        project_pgformat = {
          command = "pg_format",
          stdin = true,
          args = { "--spaces", "4", "--keyword-case", "2", "--type-case", "2",
                   "--function-case", "2", "--keep-newline", "-" },
        },
      },
      format_on_save = function(buf)
        local b = vim.bo[buf]
        if not by_ft[b.filetype] or b.buftype ~= "" or vim.b[buf].disable_autoformat
          or vim.api.nvim_buf_get_name(buf) == "" then return end
        return { timeout_ms = 3000, lsp_format = "never" }
      end,
    },
    config = function(_, opts)
      local conform = require("conform")
      conform.setup(opts)
      vim.api.nvim_create_user_command("DevCheck", check, {})
      vim.api.nvim_create_user_command("FormatHere", function()
        conform.format({ bufnr = 0, timeout_ms = 3000, lsp_format = "never" })
      end, {})
      vim.api.nvim_create_user_command("ToggleSaveFormat", function()
        if not by_ft[vim.bo.filetype] then
          vim.notify("This filetype is outside the Conform save rules")
          return
        end
        vim.b.disable_autoformat = not vim.b.disable_autoformat
        vim.notify("Format on save for this buffer: " .. (vim.b.disable_autoformat and "off" or "on"))
      end, {})
    end,
  },
}
