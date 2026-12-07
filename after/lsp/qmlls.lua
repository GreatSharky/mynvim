---@type vim.lsp.Config
return {
  cmd = { 'qmlls6' },
  -- Disable LSP semantic tokens competing with treesitter
  on_init = function(client) client.server_capabilities.semanticTokensProvider = nil end,
}
