return {
  'akinsho/toggleterm.nvim',
  version = "*",
  config = function()
    local toggleterm = require("toggleterm")
    local Terminal = require("toggleterm.terminal").Terminal

    -- =========================================================================
    --  1. 基本設定
    -- =========================================================================
    toggleterm.setup({
      size = function(term)
        if term.direction == "horizontal" then
          return 15 -- 水平分割の高さ（行数）
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4 -- 垂直分割の幅（画面幅の40%）
        end
      end,
      open_mapping = false,
      hide_numbers = true,
      shade_terminals = true,
      start_in_insert = true,
      insert_mappings = true,
      terminal_mappings = true,
      persist_size = true,
      persist_mode = true,
      direction = 'float',
      close_on_exit = true,
      shell = vim.o.shell,
      auto_scroll = true,
      float_opts = {
        border = 'single',
        width = function() return math.floor(vim.o.columns * 0.8) end,
        height = function() return math.floor(vim.o.lines * 0.8) end,
      },
    })

    -- =========================================================================
    --  2. 汎用ターミナルの定義
    -- =========================================================================
    local terminals = {
      horizontal = Terminal:new({ direction = "horizontal", count = 1 }),
      vertical = Terminal:new({ direction = "vertical", count = 2 }),
      float = Terminal:new({ direction = "float", count = 3 }),
    }

    -- =========================================================================
    --  3. キーマッピングを設定
    -- =========================================================================
    local keymap = vim.keymap

    -- 基本ターミナル
    keymap.set("n", "<leader>tt", function() terminals.horizontal:toggle() end, { desc = "Toggle horizontal terminal" })
    keymap.set("n", "<leader>tf", function() terminals.float:toggle() end, { desc = "Toggle floating terminal" })
    keymap.set("n", "<leader>tv", function() terminals.vertical:toggle() end, { desc = "Toggle vertical terminal" })

    -- 現在のファイルを実行
    keymap.set("n", "<leader>tr", function()
      vim.cmd("w") -- 実行前にまず保存
      local filetype = vim.bo.filetype
      local filepath = vim.fn.expand("%:p")
      local cmd = ""

      if filetype == "python" then
        local venv_python = vim.fn.getcwd() .. "/.venv/bin/python"
        if vim.fn.executable(venv_python) == 1 then
          cmd = venv_python .. " " .. vim.fn.shellescape(filepath)
        else
          cmd = "python3 " .. vim.fn.shellescape(filepath)
        end
      elseif filetype == "javascript" then
        cmd = "node " .. vim.fn.shellescape(filepath)
      elseif filetype == "lua" then
        cmd = "lua " .. vim.fn.shellescape(filepath)
      elseif filetype == "sh" then
        cmd = "bash " .. vim.fn.shellescape(filepath)
      else
        print("Unsupported filetype for runner: " .. filetype)
        return
      end

      Terminal:new({ cmd = cmd, direction = "float" }):toggle()
    end, { desc = "Save and run current file" })

    -- =========================================================================
    --  4. ターミナル内でのキーマッピング
    -- =========================================================================
    function _G.set_terminal_keymaps()
      local opts = { buffer = 0 }
      vim.keymap.set('t', '<esc>', [[<C-\><C-n><cmd>close<CR>]], opts)
      vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], opts)
      vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], opts)
      vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], opts)
      vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], opts)
    end

    vim.api.nvim_create_autocmd({ "TermOpen" }, {
      pattern = "term://*",
      callback = function()
        set_terminal_keymaps()
      end,
    })
  end,
}
