---@type vim.lsp.Config
return {
  cmd = { 'qmlls6' },
  on_init = function (client)
    client.server_capabilities.semanticTokensProvider = nil
  end
}
