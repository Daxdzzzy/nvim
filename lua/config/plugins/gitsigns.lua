-- Muestra en la columna lateral qué líneas cambiaste respecto a git
return {
  'lewis6991/gitsigns.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {
    on_attach = function(bufnr)
      local gs = require('gitsigns')
      local function map(lhs, rhs, desc)
        vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
      end
      map(']h', function() gs.nav_hunk('next') end, 'Next git hunk')
      map('[h', function() gs.nav_hunk('prev') end, 'Previous git hunk')
      map('<leader>gp', gs.preview_hunk, 'Preview hunk')
      map('<leader>gr', gs.reset_hunk, 'Reset hunk')
      map('<leader>gs', gs.stage_hunk, 'Stage hunk')
      map('<leader>gb', gs.blame_line, 'Blame line')
      map('<leader>gd', gs.diffthis, 'Diff this file')
    end,
  },
}
