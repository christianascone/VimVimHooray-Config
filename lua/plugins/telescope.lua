local function find_files()
  require("telescope.builtin").find_files({
    no_ignore = true,
    hidden = true,
  })
end

return {
  {
    "nvim-telescope/telescope.nvim",
    version = false,
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim", { "nvim-telescope/telescope-fzf-native.nvim", build = "make" } },
    keys = {
      { "<leader>ff", find_files, desc = "Find Files" },
      { "<leader><space>", function()
        require("telescope.builtin").git_files()
      end, desc = "Git Files" },
      { "<leader>/", function()
        require("telescope.builtin").live_grep()
      end, desc = "Live grep" },
      { "<leader>,", function()
        require("telescope.builtin").buffers()
      end, desc = "Buffers" },
      { "<leader>ss", function()
        require("telescope.builtin").lsp_document_symbols()
      end, desc = "Goto Symbol" },
      {
        "gd",
        function()
          require("telescope.builtin").lsp_definitions({ reuse_win = true })
        end,
        desc = "Goto Definition",
      },
      { "gr", "<cmd>Telescope lsp_references<cr>", desc = "References" },
      {
        "gI",
        function()
          require("telescope.builtin").lsp_implementations({ reuse_win = true })
        end,
        desc = "Goto Implementation",
      },
      {
        "gy",
        function()
          require("telescope.builtin").lsp_type_definitions({ reuse_win = true })
        end,
        desc = "Goto T[y]pe Definition",
      },
    },
    config = function()
      require("telescope").setup({
        defaults = {
          layout_strategy = "horizontal",
          layout_config = { width = 0.8 },
          file_ignore_patterns = { "node_modules" },
          path_display = {
            filename_first = {
              reverse_directories = false,
            },
          },
          prompt_prefix = " ",
          selection_caret = " ",
        },
        pickers = {},
        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        },
      })
      require("telescope").load_extension("fzf")
    end,
  },
}