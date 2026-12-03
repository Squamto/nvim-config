vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "quarto" },

  callback = function(ev)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, {
        buffer = ev.buf,
        silent = true,
        desc = desc,
      })
    end

    -- ==========================================
    -- Quarto: notebook cell execution via Molten
    -- ==========================================

    map("n", "<localleader>c", function()
      require("quarto.runner").run_cell()
    end, "Run current cell")

    map("n", "<localleader>a", function()
      require("quarto.runner").run_above()
    end, "Run cells above and current")

    map("n", "<localleader>b", function()
      require("quarto.runner").run_below()
    end, "Run cells below and current")

    map("n", "<localleader>A", function()
      require("quarto.runner").run_all()
    end, "Run all cells (current language)")

    map("n", "<localleader>R", function()
      require("quarto.runner").run_all(true)
    end, "Run all cells (all languages)")

    map("n", "<localleader>l", function()
      require("quarto.runner").run_line()
    end, "Run current line")

    map("x", "<localleader>r", function()
      require("quarto.runner").run_range()
    end, "Run selected cell range")

    -- ==========================================
    -- Molten: kernel and output management
    -- ==========================================

    map("n", "<localleader>mi",
      "<cmd>MoltenInit<CR>",
      "Initialize Molten")

    map("n", "<localleader>e",
      "<cmd>MoltenEvaluateOperator<CR>",
      "Evaluate operator selection")

    map("v", "<localleader>v",
      ":<C-u>MoltenEvaluateVisual<CR>gv",
      "Evaluate visual selection")

    map("n", "<localleader>mR",
      "<cmd>MoltenReevaluateCell<CR>",
      "Re-evaluate Molten cell")

    map("n", "<localleader>mo",
      "<cmd>noautocmd MoltenEnterOutput<CR>",
      "Open Molten output")

    map("n", "<localleader>mh",
      "<cmd>MoltenHideOutput<CR>",
      "Hide Molten output")

    map("n", "<localleader>md",
      "<cmd>MoltenDelete<CR>",
      "Delete Molten output")

    -- ==========================================
    -- Markdown: in-buffer rendering
    -- ==========================================

    map("n", "<localleader>mt",
      "<cmd>RenderMarkdown buf_toggle<CR>",
      "Toggle Markdown rendering")

    map("n", "<localleader>mp",
      "<cmd>RenderMarkdown preview<CR>",
      "Preview rendered Markdown")
  end,
})
