-- Atajos generales. Los de compilar/ejecutar están en after/ftplugin/<lenguaje>.lua
-- para que solo existan en el tipo de archivo correspondiente.
vim.keymap.set('n', '<leader>w', '<cmd>w<CR>', { desc = 'Save file' })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
