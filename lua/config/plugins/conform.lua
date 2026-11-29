-- Formateo al guardar. Usa formateadores externos si están instalados;
-- si no, cae al formateo del LSP (lsp_format = "fallback").
return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd = 'ConformInfo',
  keys = {
    { '<leader>cf', function() require('conform').format({ async = true }) end, mode = { 'n', 'v' }, desc = 'Format buffer' },
  },
  opts = {
    formatters_by_ft = {
      c = { 'clang_format' },
      cpp = { 'clang_format' },
      lua = { 'stylua' },
      python = { 'ruff_format' },
      haskell = { 'ormolu' },
      sh = { 'shfmt' },
      bash = { 'shfmt' },
      html = { 'prettier' },
      css = { 'prettier' },
      javascript = { 'prettier' },
      json = { 'prettier' },
      markdown = { 'prettier' },
      sql = { 'pg_format' },
    },
    default_format_opts = { lsp_format = 'fallback' },
    format_on_save = { timeout_ms = 1000 },
  },
}
