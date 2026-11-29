local run = require('config.custom.run')
run.map('<leader>hs', function() run.term('runghc ' .. run.file()) end, 'Run Haskell file')
