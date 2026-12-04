local Util = require("util")
-- Shortend for keymap
local function map(mode, lhs, rhs, opts)
  opts = opts or {}
  opts.silent = opts.silent ~= false
  if opts.remap and not vim.g.vscode then
    opts.remap = nil
  end
  vim.keymap.set(mode, lhs, rhs, opts)
end
-- Sidekick NES starts disabled (sidekick opts.nes.enabled = false); track state to sync copilot LSP
local _nes_enabled = false
map("n", "<leader>cS", function()
  _nes_enabled = not _nes_enabled
  require("sidekick.nes").toggle()
  if _nes_enabled then
    if vim.lsp and vim.lsp.enable then
      vim.lsp.enable("copilot")
    end
    vim.notify("Sidekick NES enabled", vim.log.levels.INFO)
  else
    -- Stop running copilot clients and prevent new ones from starting
    if vim.lsp and vim.lsp.enable then
      vim.lsp.enable("copilot", false)
    end
    for _, client in ipairs(vim.lsp.get_clients({ name = "copilot" })) do
      client.stop()
    end
    vim.notify("Sidekick NES disabled", vim.log.levels.INFO)
  end
end, { desc = "Toggle Sidekick NES" })
map("n", "<leader>CS", function()
  require("lazy").load({ plugins = { "codesnap.nvim" } })
  vim.notify("CodeSnap loaded", vim.log.levels.INFO)
end, { desc = "Enable CodeSnap" })
-- Key mapping to toggle neo-tree
map("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Toggle Nvim tree" })
map("n", "<leader>+", "<C-W>v", { desc = "Split window right", remap = true })
map("n", "<leader>-", "<C-W>s", { desc = "Split window below", remap = true })
-- new file
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })
-- Scroll
map("n", "<S-Up>", ":m-2<cr>", { desc = "Move line up" })
map("n", "<S-Down>", ":m+<cr>", { desc = "Move line down" })
map("n", "<C-S-K>", "{zz", { desc = "Go previous white line" })
map("n", "<C-S-J>", "}zz", { desc = "Go next white line" })
map("n", "{", "{zz", { desc = "Go previous white line" })
map("n", "}", "}zz", { desc = "Go next white line" })
map("n", "<C-d>", "<C-d>zz", { desc = "Page down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Page up and center" })
-- Move to window using the <ctrl> hjkl keys
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window", remap = true })
-- buffers
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "[b", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
map("n", "]b", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<leader>bO", "<cmd>BufferLineCloseOthers<cr>", { desc = "Close other buffers" })
-- quit
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })
-- Toggleterm / lazygit keys live in plugins/toggleterm.lua (lazy-loaded)

-- Lsp (telescope picker keys live in plugins/telescope.lua)
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Goto Declaration" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
map("n", "<leader>cA", function()
  vim.lsp.buf.code_action({
    context = {
      only = {
        "source",
      },
      diagnostics = {},
    },
  })
end, { desc = "Source Action" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename" })

-- DAP keys live in plugins/nvim-dap.lua (lazy-loaded)

-- Overseer
map("n", "<leader>Tt", "<cmd>OverseerToggle<cr>", { desc = "Overseer Toggle" })
map("n", "<leader>Tr", "<cmd>OverseerRun<cr>", { desc = "Overseer Run" })
--- DBUI
map("n", "<leader>db", "<cmd>DBUIToggle<cr>", { desc = "DBUI Toggle" })
--- Rest
map("n", "<leader>Rr", "<cmd>Rest run<cr>", { desc = "Rest: run" })
-- better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

--- Custom functions ---
local function searchAndReplace(mode)
  -- Prompt user for search string
  local search = vim.fn.input("Enter search string: ")
  -- Prompt user for replace string
  local replace = vim.fn.input("Enter replacement string: ")
  -- Escape search and replace strings to handle special characters
  search = vim.fn.escape(search, "/\\")
  replace = vim.fn.escape(replace, "/\\")
  local modifier = mode == "v" and "'<, '>" or "%"
  -- Perform search and replace operation in current buffer
  vim.cmd(modifier .. "s/" .. search .. "/" .. replace .. "/g")
end
map("n", "<leader>sr", searchAndReplace, { desc = "Search and replace" })
