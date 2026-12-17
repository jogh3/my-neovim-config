local registry = require("mason-registry")
local map = vim.keymap.set
require("my_config.autocmds")
local function do_install()
  local packages = {
    "python-lsp-server",
    "jdtls",
    "ast-grep",
    "bash-language-server",
    "biome",
    "clangd",
    "codebook",
    "codelldb",
    "cpptools",
    "cspell",
    "css-lsp",
    "html-lsp",
    "lua-language-server",
    "omnisharp",
    "omnisharp-mono",
    "rust-analyzer",
    "stylua",
  }

  for _, pkg_name in ipairs(packages) do
    local success, pkg = pcall(registry.get_package, pkg_name)
    
    if success and not pkg:is_installed() then
      pkg:install()
    end
  end
end

-- creates the actual command (neovim forces the first letter of the string to be uppercase)
vim.api.nvim_create_user_command("InstallLsps", do_install, {})

-- creates an abbreviation so you can just type :install_lsps
vim.cmd("cabbrev install_lsps InstallLsps")

-- local dis_hint = "lua vim.lsp.inlay_hint.enable(false)"
--
-- vim.api.nvim_create_user_command("Dis_hint", dis_hint, {})

map("n", "<leader>ti", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "toggle inlay hints" })

vim.api.nvim_create_user_command("Snaketocamel", function(opts)
  local start_line = opts.line1 - 1
  local end_line = opts.line2
  local lines = vim.api.nvim_buf_get_lines(0, start_line, end_line, false)

  for i, line in ipairs(lines) do
    -- Matches an alphanumeric character followed by one or more underscores and a letter
    lines[i] = line:gsub("(%w)_+(%a)", function(first, second)
      return first .. second:upper()
    end)
  end

  vim.api.nvim_buf_set_lines(0, start_line, end_line, false, lines)
end, { range = true })
