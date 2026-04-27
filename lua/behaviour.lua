local function setup()
vim.o.cindent = true
vim.o.cinoptions = 'f0,{1s,N-2s,(0,>2s,n-s,^-s,e-s'

vim.o.wildmode = 'longest,list:lastused,full'
vim.o.completeopt = 'fuzzy,menuone,preview'

vim.o.swapfile = true

vim.o.shiftwidth = 2
vim.o.expandtab = true

vim.o.tabstop = 8

vim.o.formatoptions = 'ctrqj/l'

vim.o.autoread = false

vim.o.laststatus = 2

local autocmd = vim.api.nvim_create_autocmd

autocmd( {'BufRead', 'BufNewFile' }, { pattern = "*.tpp", command = "set filetype=cpp" })
autocmd( {'BufWinEnter', 'WinEnter' }, { pattern = "term://*", command = "startinsert" })

local function get_session_name()
  local name = vim.trim(vim.fn.system("git rev-parse --show-superproject-working-tree"))
  if vim.v.shell_error ~= 0 then
    name = vim.fn.getcwd()
  end
  local branch = vim.trim(vim.fn.system("git branch --show-current"))
  if vim.v.shell_error == 0 then
    return name .. branch
  else
    return name
  end
end
local resession = require("resession")
autocmd('VimEnter', {
  callback = function()
    -- Don't load a session if arguments are supplied
    if vim.fn.argc(-1) == 0 and not vim.g.using_stdin then
      resession.load(get_session_name(), { dir = "dirsession", silence_errors = true })
    end
  end,
  nested = true,
})
autocmd('VimLeavePre', {
  callback = function()
    resession.save(get_session_name(), { dir = "dirsession",  notify = false })
  end,
})
autocmd('StdinReadPre', {
  callback = function()
    -- Store this for later
    vim.g.using_stdin = true
  end,
})

require("treesitter-context").setup {
  max_lines = 10
}
end

setup()
