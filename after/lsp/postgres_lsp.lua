-- Por defecto postgres_lsp solo arranca si existe postgres-language-server.jsonc.
-- Lo dejamos arrancar en cualquier .sql (incluidos los buffers de :DBUI).
-- Para que además valide contra tu BD real, crea postgres-language-server.jsonc
-- en la raíz del proyecto con los datos de conexión.
---@type vim.lsp.Config
return {
  workspace_required = false,
}
