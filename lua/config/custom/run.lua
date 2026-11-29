-- Helper: guarda el archivo y ejecuta un comando en una terminal abajo
local M = {}

function M.term(cmd)
  vim.cmd('write')
  vim.cmd('botright split | resize 15 | terminal ' .. cmd)
  vim.cmd('startinsert')
end

-- Archivo actual y nombre sin extensión, escapados para el shell
function M.file() return vim.fn.shellescape(vim.fn.expand('%')) end

function M.out() return vim.fn.shellescape(vim.fn.expand('%:r')) end

function M.map(lhs, fn, desc)
  vim.keymap.set('n', lhs, fn, { buffer = true, desc = desc })
end

return M
