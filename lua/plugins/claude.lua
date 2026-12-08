-- Configure the claude code to be part of nvim, instead of separate terminal.
--

vim.pack.add {
  'https://github.com/coder/claudecode.nvim',
  'https://github.com/folke/snacks.nvim',
}

require('claudecode').setup {}

-- Leave terminal mode without sending Esc, which would interrupt Claude.
-- To read back through the conversation, use Ctrl-o (Claude's transcript view).
vim.keymap.set('t', '<C-q>', [[<C-\><C-n>]], { desc = 'Leave terminal mode' })

vim.keymap.set('n','<leader>ac','<cmd>ClaudeCode --continue<cr>', { desc = '[C]ontinue Claude'})
vim.keymap.set('n','<leader>aC','<cmd>ClaudeCode<cr>', { desc = 'Toggle [C]laude' })
vim.keymap.set('n','<leader>ar','<cmd>ClaudeCode --resume<cr>', { desc = '[R]esume Claude' })
vim.keymap.set('n','<leader>am','<cmd>ClaudeCodeSelectModel<cr>', { desc = 'Select [M]odel' })
vim.keymap.set('v','<leader>as','<cmd>ClaudeCodeSend<cr>', { desc = '[S]end to Claude' })
vim.keymap.set('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>', { desc = '[F]ocus Claude' })
vim.keymap.set('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', { desc = '[A]ccept diff' })
vim.keymap.set('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', { desc = '[D]eny diff' })
