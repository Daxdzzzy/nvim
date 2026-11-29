-- Solo mis cambios; el resto (cmd, filetypes, root_markers) viene de nvim-lspconfig.
---@type vim.lsp.Config
return {
  on_init = function(client)
    -- Si el proyecto tiene su propio .luarc.json, respétalo
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if path ~= vim.fn.stdpath('config')
          and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then
        return
      end
    end
    -- Para la config de Neovim: Lua es LuaJIT y conoce la API `vim`
    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = { version = 'LuaJIT', path = { 'lua/?.lua', 'lua/?/init.lua' } },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    })
  end,
  settings = {
    Lua = {
      codeLens = { enable = true },
      hint = { enable = true, semicolon = 'Disable' },
      diagnostics = { globals = { 'vim' } },
    },
  },
}
