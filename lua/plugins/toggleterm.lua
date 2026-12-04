local function lazygit_toggle()
  local Terminal = require("toggleterm.terminal").Terminal
  local lazygit = Terminal:new({
    cmd = "lazygit",
    dir = "git_dir",
    direction = "float",
    float_opts = {
      width = math.floor(vim.o.columns * 0.9),
      height = math.floor(vim.o.lines * 0.9),
    },
    on_open = function()
      vim.cmd.startinsert()
    end,
    close_on_exit = true,
  })
  lazygit:toggle()
end

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm" },
    keys = {
      { "<c-\\>", mode = { "n", "t" }, desc = "Toggle terminal" },
      {
        "<leader>th",
        function()
          local count = vim.v.count
          vim.cmd(count .. "ToggleTerm direction=horizontal")
        end,
        desc = "Toggle terminal (horizontal)",
      },
      {
        "<leader>tv",
        "<cmd>ToggleTerm direction=vertical<cr>",
        desc = "Toggle terminal (vertical)",
      },
      { "<leader>gg", lazygit_toggle, desc = "Toggle Lazygit" },
    },
    config = function()
      require("toggleterm").setup({
        size = function(term)
          if term.direction == "horizontal" then
            return 15
          elseif term.direction == "vertical" then
            return vim.o.columns * 0.4
          end
        end,
        open_mapping = [[<c-\>]],
        hide_numbers = true,
        shade_filetypes = {},
        shade_terminals = true,
        start_in_insert = true,
        insert_mappings = true,
        persist_size = false,
        direction = "float",
        close_on_exit = true,
        shell = vim.o.shell,
        on_open = function(term)
          vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<Esc><Esc>", [[<C-\><C-n>]], { silent = true, noremap = true })
          local opts = { silent = true, noremap = true }
          vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-h>", [[<C-\><C-n><C-w>h]], opts)
          vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-j>", [[<C-\><C-n><C-w>j]], opts)
          vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-k>", [[<C-\><C-n><C-w>k]], opts)
          vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-l>", [[<C-\><C-n><C-w>l]], opts)
          vim.api.nvim_create_autocmd("BufEnter", {
            buffer = term.bufnr,
            callback = function()
              vim.defer_fn(function()
                vim.cmd.startinsert()
              end, 100)
            end,
          })
        end,
        float_opts = {
          border = "curved",
          winblend = 3,
          highlights = {},
        },
      })
    end,
  },
}