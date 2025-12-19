
return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local conform = require("conform")

    conform.setup({
      -- ファイルタイプごとの formatter
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        html = { "prettier" },
        json = { "jq" },

        -- 🔥 R の formatter（styler）
        -- → CRAN の styler パッケージを使用
        r = { "styler" },
      },

      -- 各 formatter の細かい定義（必要なら）
      formatters = {
        styler = {
          -- 実行コマンド（Rのstylerコマンドライン版）
          command = "R",
          args = { "--slave", "-e", "styler::style_text(readr::read_file(stdin()))" },
          stdin = true,
        },
      },
    })

    -- ▼ キーバインド：選択範囲だけ整形（全て1つにまとめる）
    vim.keymap.set("v", "<leader>f", function()
      conform.format({ async = true })
    end, { desc = "Format selected range with conform.nvim" })

    -- ▼ ノーマルモード：バッファ全体整形
    vim.keymap.set("n", "<leader>f", function()
      conform.format({ async = true })
    end, { desc = "Format entire buffer with conform.nvim" })
  end,
}
