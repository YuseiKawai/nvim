
return {
  "williamboman/mason-lspconfig.nvim",
  dependencies = {
    "williamboman/mason.nvim",
    "neovim/nvim-lspconfig",
  },
  config = function()
    -- 🕵️ プロジェクト内の仮想環境Pythonパスを検索するヘルパー関数
    local function get_python_path(workspace)
      local venv_names = { ".venv", "venv", ".env", "env" }
      for _, name in ipairs(venv_names) do
        local venv_path = workspace .. "/" .. name .. "/bin/python"
        if vim.fn.filereadable(venv_path) == 1 then
          return venv_path -- 見つかったらそのパスを返す
        end
      end
      return "python3" -- 見つからなければ、システムで利用可能な 'python3' を使う
    end

    -- mason.nvim をセットアップ
    require("mason").setup()

    local lspconfig = require("lspconfig")

    -- ⚙️ mason-lspconfig のセットアップ（ここに全てをまとめる）
    require("mason-lspconfig").setup({
      -- インストールするLSPサーバーのリスト
      ensure_installed = {
        "lua_ls",
        "r_language_server",
        "pyright",
        "ruff",
        "html",
        "yamlls",
        "jsonls",
        "typos_lsp",
      },

      -- ❗ ここが変更点：サーバーごとの設定は 'handlers' の中で行う
      handlers = {
        -- デフォルトのハンドラ（ほとんどのLSPはこれでOK）
        function(server_name)
          lspconfig[server_name].setup({})
        end,

        -- Python (pyright) のための特別な設定
        ["pyright"] = function()
          lspconfig.pyright.setup({
            settings = {
              python = {
                -- 上のヘルパー関数を呼び出してPythonのパスを動的に設定
                pythonPath = get_python_path(vim.fn.getcwd()),
              },
            },
          })
        end,
      },
    })
  end,
}
