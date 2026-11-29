return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local dashboard = require("alpha.themes.dashboard")
    local dw = vim.fn.strdisplaywidth

    local ascii = {
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⢶⠒⠢⣀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢛⣲⣨⣽⢲⣎⣦⠱⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⢿⣷⣿⣿⣾⣿⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣿⠉⠷⡿⣉⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⡤⠤⠖⠖⠒⠲⢄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀ ",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣻⠀⠀⢀⡀⠋⢹⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀    ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠤⠖⠋⠁⠀⠀⠀⠀⠀⠀⠀⢠⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢄ ",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣦⡀⠬⠍⣠⡉⠀⠀⠀⢀⡀⠀⠀⠀⠀⠀    ⠀⠀⠀⠀⠀⠀⢀⠴⠚⠁⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣠⣞⣀⡀⢀⣀⡤⠤⠤⣀⠀⠀⠀⠀⠀⠀⣰⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸ ",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠽⠿⢋⣽⣿⣿⣶⣿⣿⣷⢶⣴⠊⣾⣿⣦⠀⠀⠀⠀    ⠀⠀⠀⠀⡠⠚⠁⠀⠀⠀⠀⠀⠀⠀⢀⠤⠒⢉⡭⠚⠁⢀⣴⠞⠻⡆⠀⠀⠀⠀⣇⠀⠀⠀⠀⢰⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠋ ",
      "⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⢻⣿⣿⡿⢻⣿⡹⣟⠿⣾⣾⣿⣿⣿⡧⠀⠀⠀    ⠀⠀⢀⡼⠁⠀⠀⠀⠀⠀⠀⠀⢠⠔⢁⡠⠖⢉⡰⣢⡶⠋⠀⣠⡞⠁⠀⠀⢀⡴⠋⠀⠀⠀⠀⠘⠤⡀⣀⣀⣤⠶⠀⠀⠀⠀⡠⠔⠁ ",
      "⠀⠀⠀⠀⠀⠀⢠⡏⡠⠈⢺⠇⠉⠹⡏⠉⠉⠙⣵⡹⣿⣿⣿⣿⣷⣦⠀⠀        ⠀⠀⢸⠀⠀⠀⠀⠀⠀⣠⢤⣤⣿⣚⠁⣠⠔⢋⡾⠫⠦⠴⠚⠉⠀⢀⡤⠖⢋⣤⠖⢠⡤⠤⢒⠒⠒⢲⣶⠾⠥⠤⠤⠖⠚⠉ ",
      "⠀⠀⠀⠀⠀⢠⣸⣿⠁⠈⢿⠀⠀⢠⡇⠀⠀⠀⣠⣃⣨⣿⣿⣿⣏⢆⠀⠀        ⠀⠀⠘⢦⣀⣀⣀⡴⠟⠒⠉⠀⠈⠉⠉⣀⡾⢋⣀⣀⣠⣤⡴⢖⣾⠟⣠⣴⠶⣡⢴⣽⠗⣪⠟⠀⣰⠟⢁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⣔⣊⣻⣿⣷⣦⣮⣇⣤⣼⣿⣦⣤⣾⣿⡻⣿⣿⣿⢻⣿⣆⠑⢦        ⠈⠋⠉⠉⠉⠉⠉⢿⠛⠓⠒⠒⣒⣾⠟⠛⠉⠉⠁⣰⢞⣡⡶⣫⠵⣿⣟⠵⣫⡷⠋⢱⠟⣡⣴⢟⡡⠖⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠜⢀⣩⣿⡟⢟⣿⣿⠛⠉⣮⣟⣿⣿⠁⠈⠿⣿⣿⣿⠀⠻⣿⣆⠤⠁   ⠀⠀⠀⠀⠀⠀⠀⠀⠉⠁⠈⠉⠉⠀⠀⠀⠀⠀⠀⠉⠁⠀⠉⠀⠈⠉⠁⠀⠉⠀⠀⠈⠁⠀⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠈⣴⢟⣿⠟⠀⠀⠻⣧⣤⢰⢇⣨⠀⣽⠦⢉⣿⣿⣿⡿⠀⠀⡿⠁⢠⢀⡖",
      "⢀⠈⢀⣷⣿⠋⠀⠀⠀⠀⠹⣧⣾⣿⡻⣎⣀⣴⣾⣿⣿⣿⠃⠀⠰⠁⣠⢎⡾⠁",
      "⠛⢿⣦⡀⠈⠠⣀⠀⠀⠀⠀⢨⡛⢩⣿⣿⣿⣧⣾⡟⣵⡟⠀⠀⣀⡾⢋⡾⠁⠀",
      "⠀⠀⠙⠿⢷⣦⣌⡑⠄⠀⡔⢺⣝⣾⣿⣿⢿⣿⣯⣾⣿⣇⠀⣸⣿⣵⠟⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠈⠙⠿⣶⣡⣿⣿⣿⣿⣿⠻⣿⣿⡿⣿⢿⣿⠾⣾⡿⠃⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⡟⣿⡙⣧⣿⣿⣿⣿⡿⣁⣀⣶⣿⡏⠁⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⢠⣶⣿⡟⢀⡇⢳⢸⣿⣿⣿⣿⣧⡿⠿⣿⣿⡟⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠸⠿⡿⣠⠞⠀⠸⢘⣿⣿⢿⣿⣿⣷⠀⠸⠁⠀⠀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⢀⣰⠁⣀⡀⢠⣾⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⣮⠀⠀⠀⠀⣠⡌⠀⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⡿⠻⠿⣿⣿⣿⣿⣿⠘⣿⣿⣷⣶⣾⣿⡿⠛⡄⠀⠀⠀⠀",
      "⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⣿⣿⡇⠀⠸⣿⣿⣿⣿⣿⠁⠀⠰⠀⠀⠀⠀",
    }

    local entries = {
      { key = "f", icon = 0xf002, label = "Find file",    cmd = "<cmd>Telescope find_files<CR>" },
      { key = "n", icon = 0xf15b, label = "New file",     cmd = "<cmd>ene <BAR> startinsert<CR>" },
      { key = "r", icon = 0xf1da, label = "Recent files", cmd = "<cmd>Telescope oldfiles<CR>" },
      { key = "t", icon = 0xf0f6, label = "Find text",    cmd = "<cmd>Telescope live_grep<CR>" },
      { key = "c", icon = 0xf013, label = "Config",       cmd = "<cmd>e $MYVIMRC<CR>" },
      { key = "l", icon = 0xf1b2, label = "Lazy",         cmd = "<cmd>Lazy<CR>" },
      { key = "q", icon = 0xf011, label = "Quit",         cmd = "<cmd>qa<CR>" },
    }


    local spacing = 0  -- filas vacías entre una entrada y la siguiente
    local box_row = 15 -- fila del ASCII donde empieza el cuadro (1 = primera)
    local box_col = 33 -- columna donde empieza el cuadro (0 = primera)
    local box_extra = 24
    local fig_w = 30    -- columnas de la figura izquierda que se reflejan a la derecha
    local mirror_gap = 3 -- espacio entre el menú y la figura reflejada (3 = igual que a la izquierda)

    -- refleja una línea braille horizontalmente (invierte el orden e intercambia
    -- la columna izquierda de puntos 1,2,3,7 con la derecha 4,5,6,8)
    local function mirror(s)
      local out = {}
      for _, c in ipairs(vim.fn.split(s, "\\zs")) do
        local n = vim.fn.char2nr(c)
        if n >= 0x2800 and n <= 0x28FF then
          local b = n - 0x2800
          b = bit.lshift(bit.band(b, 0x07), 3) + bit.rshift(bit.band(b, 0x38), 3)
            + bit.lshift(bit.band(b, 0x40), 1) + bit.rshift(bit.band(b, 0x80), 1)
          c = vim.fn.nr2char(0x2800 + b)
        end
        table.insert(out, 1, c)
      end
      return table.concat(out)
    end

    local function pad(s, w)
      return s .. string.rep(" ", w - dw(s))
    end

    local aw = 0
    for _, l in ipairs(ascii) do
      aw = math.max(aw, dw(l))
    end

    local labels, lw = {}, 0
    for i, e in ipairs(entries) do
      labels[i] = vim.fn.nr2char(e.icon) .. "  " .. e.label
      lw = math.max(lw, dw(labels[i]))
    end

    local inner = lw + 8 + box_extra
    local title = "─ Menu "
    local blank = { text = "│" .. string.rep(" ", inner) .. "│" }
    local box = {
      { text = "╭" .. title .. string.rep("─", inner - dw(title)) .. "╮" },
      blank,
    }
    for i, e in ipairs(entries) do
      if i > 1 then
        for _ = 1, spacing do
          box[#box + 1] = blank
        end
      end
      local head = "│  " .. pad(labels[i], lw + box_extra) .. "   "
      box[#box + 1] = { text = head .. e.key .. "  │", entry = e, key_from = #head, key_to = #head + #e.key }
    end
    box[#box + 1] = blank
    box[#box + 1] = { text = "╰" .. string.rep("─", inner) .. "╯" }

    -- cuadro centrado verticalmente respecto al ASCII
    local box_w = inner + 2
    -- la figura reflejada empieza justo después del menú; el dibujo que pase de ahí se recorta
    aw = box_col + box_w + mirror_gap

    local total = math.max(#ascii, box_row - 1 + #box)
    local layout = { { type = "padding", val = 2 } }

    for r = 1, total do
      local art = vim.fn.strcharpart(pad(ascii[r] or "", aw), 0, aw)
      local fig = vim.fn.strcharpart(ascii[r] or "", 0, fig_w)
      local tail = mirror(pad(fig, fig_w))
      local b = box[r - box_row + 1]
      local base = { position = "center" } -- todas las filas miden lo mismo, así el bloque queda centrado
      if not b then
        layout[#layout + 1] = { type = "text", val = art .. tail, opts = vim.tbl_extend("force", base, { hl = "Type" }) }
      else
        local pre = vim.fn.strcharpart(art, 0, box_col)
        local post = vim.fn.strcharpart(art, box_col + box_w)
        local row = pre .. b.text .. post .. tail
        local hl = { { "Type", 0, #pre }, { "Type", #pre + #b.text, #row } }
        if b.entry then
          hl[#hl + 1] = { "FloatBorder", #pre, #pre + 3 }
          hl[#hl + 1] = { "Keyword", #pre + b.key_from, #pre + b.key_to }
          hl[#hl + 1] = { "FloatBorder", #pre + #b.text - 3, #pre + #b.text }
          local btn = dashboard.button(b.entry.key, row, b.entry.cmd)
          btn.opts = vim.tbl_extend("force", base, {
            cursor = #pre + 5,
            keymap = btn.opts.keymap,
            hl = hl,
          })
          layout[#layout + 1] = btn
        else
          hl[#hl + 1] = { "FloatBorder", #pre, #pre + #b.text }
          layout[#layout + 1] = { type = "text", val = row, opts = vim.tbl_extend("force", base, { hl = hl }) }
        end
      end
    end

    dashboard.config.layout = layout
    require("alpha").setup(dashboard.config)

    -- Si se abre una ventana normal (no flotante) mientras la pantalla de
    -- inicio sigue visible (p. ej. el panel de DBUI con <leader>db), se
    -- reemplaza la pantalla de inicio por un buffer vacío para que no se
    -- quede ahí y no dé errores de "not modifiable".
    vim.api.nvim_create_autocmd("BufWinEnter", {
      group = vim.api.nvim_create_augroup("AlphaAutoClose", { clear = true }),
      callback = function()
        vim.schedule(function()
          local cur = vim.api.nvim_get_current_win()
          if vim.bo.filetype == "alpha" or vim.api.nvim_win_get_config(cur).relative ~= "" then
            return
          end
          for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            local buf = vim.api.nvim_win_get_buf(win)
            if win ~= cur and vim.bo[buf].filetype == "alpha" then
              vim.api.nvim_win_call(win, function()
                vim.cmd("enew")
              end)
            end
          end
        end)
      end,
    })
  end,
}
