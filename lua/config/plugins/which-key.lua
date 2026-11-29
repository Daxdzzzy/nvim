-- Al presionar <leader> (espacio) y esperar, muestra los atajos disponibles
return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    spec = {
      { '<leader>f', group = 'Find (Telescope)' },
      { '<leader>g', group = 'Git' },
      { '<leader>c', group = 'Code / Compile' },
      { '<leader>d', group = 'Database' },
      { '<leader>v', group = 'Diagnostics' },
    },
  },
  keys = {
    { '<leader>?', function() require('which-key').show({ global = false }) end, desc = 'Keymaps del buffer' },
  },
}
