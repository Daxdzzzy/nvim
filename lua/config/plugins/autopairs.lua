-- Autopairs: al escribir ( [ { " ' ` se pone automáticamente el cierre.
-- Si escribes el cierre a mano, salta por encima en vez de duplicarlo.
-- Backspace sobre el par vacío borra los dos. Enter entre {} abre bloque indentado.
return {
  'windwp/nvim-autopairs',
  event = 'InsertEnter',
  opts = {
    check_ts = true,                         -- usa treesitter para no cerrar dentro de strings/comentarios
    disable_filetype = { 'TelescopePrompt' },
    fast_wrap = { map = '<M-e>' },           -- Alt-e: envuelve la palabra siguiente con el par
  },
}
