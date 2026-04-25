local function setup()
  local opts = { silent = true }

  -- undo nvim remapping of Y
  vim.keymap.del('n', 'Y')

  local map = vim.keymap.set
  -- clipboard
  map('n', '<LeftRelease>', '"*ygv', { desc = "Copy mouse selection to clipboard" })

  -- buffer switching
  map('n', '<F1>', '<cmd>bp<CR>', { desc = "Previous buffer" })
  map('n', '<F2>', '<cmd>bn<CR>', { desc = "Next buffer" })
  map('n', '<F3>', '<cmd>b#<CR>', { desc = "Previously visited buffer" })

  -- typo
  map('n', ':B', ':b', opts)
  map('n', ':W', ':w', opts)
  map('n', ':E', ':e', opts)

  -- cd $(dirname $file)
  map('n', '<F4>', '<cmd>lcd %:p:h<CR>', { desc = "cd $(dirname file)" })

  -- diff on/off 2 buffers
  map('n', '<leader>d2', '<cmd>diffthis<CR><C-W><C-W><cmd>diffthis<CR>', { desc = "[d]iff [2] windows" })
  map('n', '<leader>r2', '<cmd>diffoff!<CR>', { desc = "[r]emove diff [2] windows" })

  -- terminal escape and navigation
  map('t', '<Esc>', '<C-\\><C-n>', opts)
  map('t', '<C-h>', '<C-\\><C-n><C-w>h', opts)
  map('t', '<C-j>', '<C-\\><C-n><C-w>j', opts)
  map('t', '<C-k>', '<C-\\><C-n><C-w>k', opts)
  map('t', '<C-l>', '<C-\\><C-n><C-w>l', opts)

  -- resession
  local resession = require('resession')
  map('n', '<leader>Ss', resession.save, { desc = "[S]ession [s]ave" } )
  map('n', '<leader>Sl', resession.load, { desc = "[S]ession [l]oad" } )
  map('n', '<leader>Sd', resession.delete,{desc = "[S]ession [d]elete"})
end

setup()
