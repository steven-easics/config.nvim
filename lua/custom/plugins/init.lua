-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

---@module 'lazy'
---@type LazySpec
return {
  { 'jghauser/mkdir.nvim' },
  { 'tpope/vim-abolish' }, -- for switching casing cr..
  { 'andymass/vim-matchup' },
  { 'stevearc/resession.nvim', opts={} },
  { 'akinsho/toggleterm.nvim' },
  { 'nvim-treesitter/nvim-treesitter-context' },
  { 'farmergreg/vim-lastplace' },
  { 'nvim-treesitter/nvim-treesitter-textobjects' },
  { 'dcharbon/vim-flatbuffers' },
  { 's1n7ax/nvim-window-picker' },
  { 'HawkinsT/pathfinder.nvim' },
  --{ 'github/copilot.vim' },
  --{ 'folke/sidekick.nvim' },
  {
    "debugloop/telescope-undo.nvim",
    dependencies = { -- note how they're inverted to above example
      {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
      },
    },
    keys = {
      { -- lazy style key map
        "<leader>su",
        "<cmd>Telescope undo<cr>",
        desc = "undo history",
      },
    },
    opts = {
      -- don't use `defaults = { }` here, do this in the main telescope spec
      extensions = {
        undo = {
          -- telescope-undo.nvim config, see below
        },
        -- no other extensions here, they can have their own spec too
      },
    },
    config = function(_, opts)
      -- Calling telescope's setup from multiple specs does not hurt, it will happily merge the
      -- configs for us. We won't use data, as everything is in it's own namespace (telescope
      -- defaults, as well as each extension).
      require("telescope").setup(opts)
      require("telescope").load_extension("undo")
    end,
},
}
