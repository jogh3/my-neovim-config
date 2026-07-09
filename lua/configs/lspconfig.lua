require("nvchad.configs.lspconfig").defaults()
local servers = {  "eslint-lsp","ast-grep","bash-language-server","biome","clangd","codebook","css-lsp","html-lsp","jdtls","lua-language-server","omnisharp","omnisharp-mono","python-lsp-server","rust-analyzer","stylua" }
local nvlsp = require "nvchad.configs.lspconfig"

vim.lsp.enable(servers)
-- lsps with default config
-- replace this with
for _, lsp in ipairs(servers) do
  vim.lsp.config("*", {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  })
end

-- with this maybe at some point
-- vim.api.nvim_create_autocmd("LspAttach", {
--   callback = function(args)
--     local client = vim.lsp.get_client_by_id(args.data.client_id)
--     nvlsp.on_attach(client, args.buf)
--   end,
-- })
-- read :h vim.lsp.config for changing options of lsp servers

