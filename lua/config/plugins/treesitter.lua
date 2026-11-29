-- nvim-treesitter (rama `main`): ya no hace nada por sí solo.
-- Hay que (1) instalar los parsers y (2) activar treesitter en cada buffer.
-- Requiere `tree-sitter-cli` instalado:  sudo pacman -S tree-sitter-cli
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local parsers = {
      'c', 'cpp', 'rust', 'python', 'haskell', 'java', 'lua', 'bash',
      'json', 'html', 'css', 'javascript', 'latex', 'bibtex', 'sql',
      'markdown', 'markdown_inline', 'vim', 'vimdoc', 'query',
    }

    if vim.fn.executable('tree-sitter') == 1 then
      require('nvim-treesitter').install(parsers)
    else
      vim.notify_once('[treesitter] Falta tree-sitter-cli: sudo pacman -S tree-sitter-cli', vim.log.levels.WARN)
    end

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('my.treesitter', {}),
      callback = function(ev)
        -- Activa resaltado si existe parser para este lenguaje (si no, no pasa nada)
        if pcall(vim.treesitter.start, ev.buf) then
          -- Indentación basada en treesitter (vimtex maneja la de LaTeX)
          if vim.bo[ev.buf].filetype ~= 'tex' then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end
      end,
    })
  end,
}
