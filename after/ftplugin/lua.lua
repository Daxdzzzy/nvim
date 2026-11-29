local run = require('config.custom.run')
run.map('<leader>cl', function() run.term('lua ' .. run.file()) end, 'Run Lua file')
