
return {
  "keaising/im-select.nvim",
  event = { "InsertEnter", "InsertLeave" },
  config = function()
    require("im_select").setup({
      -- ノーマルモード時に使う英語 IM（ここでは ABC）
      default_im_select = "com.apple.keylayout.ABC",

      -- ノーマルモード移行時に英語 IM に切り替え
      set_default_events = { "InsertLeave" },

      -- 挿入モードに戻ったら元の IM を復元（例：日本語入力など）
      restore_events = { "InsertEnter" },

      -- `im-select` コマンドのパス（環境に応じて確認）
      im_select_command = "/opt/homebrew/bin/im-select",

      -- エラー非表示
      keep_quiet_on_no_binary = true,
    })
  end,
}

