vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4

local run = require('config.custom.run')

run.map('<leader>cc', function()
  run.term(('gcc %s -o %s && ./%s'):format(run.file(), run.out(), run.out()))
end, 'Compile & Run')

-- -lm va DESPUÉS del archivo fuente, si no el enlazador puede no encontrar sqrt, pow...
run.map('<leader>co', function()
  run.term(('gcc -fopenmp %s -o %s -lm && ./%s'):format(run.file(), run.out(), run.out()))
end, 'Compile with OpenMP & Run')

run.map('<leader>ci', function()
  local np = vim.fn.input('Número de procesos MPI: ', '4')
  if np == '' then return end
  run.term(('mpicc %s -o %s && mpirun -np %s ./%s'):format(run.file(), run.out(), np, run.out()))
end, 'Compile with MPI & Run')
