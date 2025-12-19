return {
  'Vigemus/iron.nvim',
  keys = {
    { "<leader>rs", function() require("iron.core").repl_for(vim.bo.filetype) end, desc = "Start REPL" },
    { "<leader>rf", function() require("iron.view").focus() end, desc = "Focus/Toggle REPL" },
    { "<leader>rh", function() require("iron.core").close() end, desc = "Hide REPL" },
    { "<leader>rr", function() require("iron.core").restart() end, desc = "Restart REPL" },
    { "<leader>l", function() require("iron.core").send_line() end, desc = "Send line" },
    { "<leader>v", function() require("iron.core").visual_send() end, mode = "v", desc = "Send selection" },
    { "<leader>sf", function() require("iron.core").send_file() end, desc = "Send file" },
    { "<leader>ri", function() require("iron.core").send('import sys; print(f"Python executable: {sys.executable}")') end, desc = "Show Python env info" },
  },
  config = function()
    local iron = require("iron.core")
    local view = require("iron.view")

    -- Python仮想環境を自動で検出し、実行コマンドを返す関数
    local function get_python_command()
      local current_dir = vim.fn.getcwd()
      local possible_venvs = {
        current_dir .. "/.venv/bin/python",
        current_dir .. "/venv/bin/python",
      }
      for _, path in ipairs(possible_venvs) do
        if vim.fn.executable(path) == 1 then
          print("Iron.nvim: Using venv -> " .. path)
          if vim.fn.executable(vim.fn.fnamemodify(path, ":h") .. "/ipython") == 1 then
            return { vim.fn.fnamemodify(path, ":h") .. "/ipython", "--no-autoindent" }
          end
          return { path }
        end
      end
      print("Iron.nvim: Using system python")
      return { "python" }
    end

    iron.setup {
      config = {
        scratch_repl = true,
        repl_definition = {
          python = { command = get_python_command },
        },
        -- ❗ 動作が安定している左右分割（vertical split）の設定に戻します
        repl_open_cmd = "botright 30split", -- ⬅️ 100文字分の幅で右側に開く
      },
      highlight = { italic = true },
      ignore_blank_lines = true,
    }
  end,
}
