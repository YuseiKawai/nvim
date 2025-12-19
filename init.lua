-- =============================================================================
--  ターミナルの設定を強制的に修正
-- =============================================================================
-- Macの標準的なシェルであるzshを明示的に指定
vim.o.shell = "zsh"

-- シェルにコマンドを渡す際のフラグを'-c'に固定
vim.o.shellcmdflag = "-c"

-- ターミナルコマンドが実行された際の挙動をNeovim内部に限定する
-- これがWezTermの新しいタブが開くのを防ぎます
vim.g.terminal_shell = "zsh"
-- =============================================================================



-- lazy.nvim boot strap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- local plugins
local plugins = {
    { import = "plugins" },
}


-- local opts
local opts = {
    root = vim.fn.stdpath("data") .. "/lazy",
    lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json",
    concurrency = 10,
    checker = { enabled = true },
    log = { level = "info" },
}

-- leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- lazy setup
require("lazy").setup(plugins, opts)

-- require core/ and user/
require("core.options")
require("core.autocmds")
require("core.keymaps")
require("user.ui")


-- error log mason
vim.g.mason_log_level = "debug"
require("mason").setup({
  log_level = vim.log.levels.DEBUG
})

-- 仮想テキストを消す
vim.diagnostic.config({
  virtual_text = false,
  underline = false, -- 下線も消したい場合
})

vim.o.shell = "zsh"
