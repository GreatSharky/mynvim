vim.loader.enable() -- Enable faster startup by caching compiled Lua modules

require 'config.options' -- first: leader must be set before any mappings
require 'config.keymaps'
require 'config.autocmds'
require 'config.diagnostics'
require 'config.pack' -- must come before the first vim.pack.add

require 'plugins.colorscheme'
require 'plugins.ui' -- sets up icons used by later plugins
require 'plugins.editing'
require 'plugins.git'
require 'plugins.telescope'
require 'plugins.neo-tree'
require 'plugins.lsp' -- sets up mason, which debug also uses
require 'plugins.completion'
require 'plugins.formatting'
require 'plugins.treesitter'
require 'plugins.debug'
require 'plugins.claude'
