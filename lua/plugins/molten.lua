return {
  {
    "benlubas/molten-nvim",

    version = "^1.0.0", -- Versão estável para 2026
    build = ":UpdateRemotePlugins",
    dependencies = { "3rd/image.nvim" },
    init = function()
      -- Configurações de interface e comportamento
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_open_output = false
      vim.g.molten_virt_text_output = true -- Exibe resultados curtos ao lado da linha
      vim.g.molten_use_border_highlights = true
      vim.g.molten_virt_lines_off_by_1 = true
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<cr>",                desc = "Initialize Molten" },
      { "<leader>me", ":MoltenEvaluateOperator<cr>",    desc = "Evaluate Operator" },
      { "<leader>ml", ":MoltenEvaluateLine<cr>",        desc = "Run Line" },
      { "<leader>mr", ":MoltenReevaluateCell<cr>",      desc = "Re-evaluate Cell" },
      { "<leader>md", ":MoltenDelete<cr>",              desc = "Molten Delete" },
      { "<leader>mh", ":MoltenHideOutput<cr>",          desc = "Hide Output" },
      { "<leader>ms", ":MoltenShowOutput<cr>",          desc = "Show Output" },
      -- Adicionado: Executar seleção em modo visual
      { "<leader>mv", ":<C-u>MoltenEvaluateVisual<cr>", mode = "v",                desc = "Evaluate Visual Selection" },
    },
  },

  -- Opcional: Configuração do image.nvim para renderizar os gráficos dentro do Neovim
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- ou "ueberzug", "wezterm" dependendo do seu terminal
      max_width = 100,
      max_height = 12,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
  },
}
