vim.pack.add { 'https://github.com/obsidian-nvim/obsidian.nvim' }

require('obsidian').setup {

  -- version = '*', -- use latest release, remove to use latest commit
  -- ft = 'markdown',
  legacy_commands = false, -- this will be removed in the next major release
  -- Disable footer to avoid "calling 'backlinks' on bad self" when timer runs
  -- after buffer is closed/reused (plugin bug: footer doesn't validate buffer).
  footer = { enabled = false },
  workspaces = {
    {
      name = 'MyOnlyVault',
      path = '~/AdisObsidianSyncVault',
    },
  },
  keys = {
    { '<leader>o', '', desc = 'Obsidian' },
    { '<leader>oq', '<cmd>Obsidian quick_switch<cr>', desc = 'Obsidian Quickswitcher' },
  },
}
