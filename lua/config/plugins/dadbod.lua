-- Cliente de bases de datos. Uso:
--   <leader>db  abre/cierra el panel (:DBUIToggle)
--   :DBUIAddConnection  -> postgresql://usuario:contraseña@localhost:5432/nombre_bd
--   En el panel: Enter abre la BD, "New query" crea un buffer SQL.
--   En el buffer SQL: <leader>S ejecuta (toda la consulta o la selección visual),
--   guardar (:w) también ejecuta.
return {
  'kristijanhusak/vim-dadbod-ui',
  dependencies = {
    { 'tpope/vim-dadbod',                     lazy = true },
    { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
  },
  cmd = {
    'DBUI',
    'DBUIToggle',
    'DBUIAddConnection',
    'DBUIFindBuffer',
  },
  keys = {
    { '<leader>db', '<cmd>DBUIToggle<CR>', desc = 'Toggle database UI' },
    { '<leader>df', '<cmd>DBUIFindBuffer<CR>', desc = 'Attach buffer to a DB' },
  },
  init = function()
    vim.g.db_ui_use_nerd_fonts = 1
    -- Muestra mensajes de "ejecutando consulta" / tiempo que tardó
    vim.g.db_ui_show_database_icon = 1
    vim.g.db_ui_win_position = 'left'
  end,
}
