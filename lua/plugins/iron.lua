return {
  "Vigemus/iron.nvim",                                          -- URL do plugin
  cmd = { "IronRepl", "IronFocus", "IronHide", "IronRestart" }, -- Carrega o plugin ao usar esses comandos
  event = "VeryLazy",
  config = function()
    local iron = require("iron.core")
    local view = require("iron.view")
    local common = require("iron.fts.common")

    iron.setup({
      config = {
        -- Se o REPL deve ser descartado ou não ao fechar
        scratch_repl = true,

        -- Definições dos REPLs por linguagem
        repl_definition = {
          sh = {
            command = { "zsh" },
          },
          python = {
            command = { "python3" },
            format = common.bracketed_paste_python,
            block_dividers = { "# %%", "#%%" },
            env = { PYTHON_BASIC_REPL = "1" }, -- Necessário para Python 3.13+
          },
        },

        -- Define o filetype do buffer do REPL
        repl_filetype = function(bufnr, ft)
          return ft
        end,

        -- Integração com nvim-dap
        dap_integration = true,

        -- Onde a janela do REPL abrirá (embaixo, com 40 linhas)
        repl_open_cmd = view.right(40),
      },

      -- Atalhos internos do Iron
      keymaps = {
        toggle_repl = "<space>rr",
        restart_repl = "<space>rR",
        send_motion = "<space>sc",
        visual_send = "<space>sc",
        send_file = "<space>sf",
        send_line = "<space>sl",
        send_paragraph = "<space>sp",
        send_until_cursor = "<space>su",
        send_mark = "<space>sm",
        send_code_block = "<space>sb",
        send_code_block_and_move = "<space>sn",
        mark_motion = "<space>mc",
        mark_visual = "<space>mc",
        remove_mark = "<space>md",
        cr = "<space>s<cr>",
        interrupt = "<space>s<space>",
        exit = "<space>sq",
        clear = "<space>cl",
      },

      highlight = {
        italic = true,
      },
      ignore_blank_lines = true,
    })

    -- Comandos extras para Focar e Esconder o REPL (Fora do setup)
    vim.keymap.set("n", "<space>rf", "<cmd>IronFocus<cr>", { desc = "Focar no REPL" })
    vim.keymap.set("n", "<space>rh", "<cmd>IronHide<cr>", { desc = "Esconder REPL" })

    -------------------------------------------------------------------------------
    -- REMAPEAMENTOS DE TERMINAL (DENTRO DO CONFIG DO PLUGIN)
    -------------------------------------------------------------------------------
    -- Sair do modo terminal com ESC
    vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Sair do modo terminal" })

    -- Navegação entre janelas direto do terminal
    vim.keymap.set("t", "<C-w>h", [[<C-\><C-n><C-w>h]], { desc = "Janela Esquerda" })
    vim.keymap.set("t", "<C-w>j", [[<C-\><C-n><C-w>j]], { desc = "Janela Baixo" })
    vim.keymap.set("t", "<C-w>k", [[<C-\><C-n><C-w>k]], { desc = "Janela Cima" })
    vim.keymap.set("t", "<C-w>l", [[<C-\><C-n><C-w>l]], { desc = "Janela Direita" })
  end,
}
