local run = require('config.custom.run')
run.map('<leader>zo', function() run.term('python3 ' .. run.file()) end, 'Run Python file')
