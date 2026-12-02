-- nvim-treesitter "main" branch (the old `nvim-treesitter.configs` module is gone).
-- Installing parsers requires the tree-sitter CLI: `sudo pacman -S tree-sitter-cli`
local parsers = { "lua", "vim", "vimdoc", "python", "cpp" }

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- main branch does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup()

      if vim.fn.executable("tree-sitter") == 1 then
        ts.install(parsers) -- async, no-op if already installed
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          -- vimtex handles latex syntax itself (conceal, math zones)
          if args.match == "tex" or args.match == "latex" then
            return
          end
          -- start highlighting if a parser exists for this filetype; silently skip otherwise
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
