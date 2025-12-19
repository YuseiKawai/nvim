local opt = vim.opt

-- File setting
vim.opt.encoding = 'utf-8'
vim.opt.fileencoding = 'utf-8'
vim.opt.swapfile = false -- スワップファイルを作成しない

-- .r/.Rファイルに特定のエンコーディング設定を追加
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.r", "*.R"},
  callback = function()
    vim.opt_local.fileencoding = "utf-8"
  end
})


-- jj as normal mode
vim.api.nvim_set_keymap("i", "jj", "<Esc>", { noremap = true, silent = true })

-- registor as clippboard
vim.opt.clipboard:append({ "unnamedplus" })
vim.api.nvim_set_keymap("n", "x", '"_x', { noremap = true, silent = true })


-- menu and command
vim.opt.wildmenu = true -- コマンドラインで補完
vim.opt.cmdheight = 1 -- コマンドラインの表示行数
vim.opt.laststatus = 2 -- 下部にステータスラインを表示
vim.opt.showcmd = true -- コマンドラインに入力されたコマンドを表示

-- 「※」等の記号を打つと、半角文字と重なる問題がある。「※」などを全角文字の幅で表示するために設定する
opt.ambiwidth = 'double'

-- 新しい行を改行で追加した時に、ひとつ上の行のインデントを引き継がせます。
opt.autoindent = true
opt.smartindent = true

-- smartindent と cindent を両方 true にしたときは、cindent のみ true になるようです。
-- opt.cindent = true
-- カーソルが存在する行にハイライトを当ててくれます。
opt.cursorline = true

-- カーソルが存在する列にハイライトを当てたい場合、下記をtrueにする。
-- opt.cursorculumn = true

-- TABキーを押した時に、2文字分の幅を持ったTABが表示されます。
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2

-- tabstop で設定した数の分の半角スペースが入力されます。
opt.expandtab = true

-- leadr key
vim.opt.relativenumber = true
vim.opt.number = true

-- インタフェース
vim.opt.winblend = 0 -- ウィンドウの不透明度
vim.opt.pumblend = 0 -- ポップアップメニューの不透明度
vim.opt.showtabline = 2 -- タブラインを表示する設定
vim.opt.signcolumn = "yes" -- サインカラムを表示
