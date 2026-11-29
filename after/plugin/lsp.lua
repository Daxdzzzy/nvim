-- Las configuraciones de cada servidor vienen de nvim-lspconfig (su carpeta lsp/).
-- Aquí solo los activamos con su nombre oficial. Si quieres cambiar algo de uno,
-- crea after/lsp/<nombre>.lua con SOLO lo que cambias: Va en after/ para que gane sobre el de lspconfig.
-- Nombres: https://github.com/neovim/nvim-lspconfig/tree/master/lsp
vim.lsp.enable({
  'lua_ls', 'clangd', 'rust_analyzer', 'bashls',
  'jdtls', 'postgres_lsp', 'hls', 'jsonls', 'marksman',
  'texlab', 'pyright', 'html',
})
-- El formateo al guardar lo hace conform.nvim (lua/config/plugins/conform.lua).
