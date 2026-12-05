# **:triangular_flag_on_post: VimVimHooray Config**

![project version](https://img.shields.io/badge/project-1.1.0-brightgreen.svg)
![review status](https://img.shields.io/badge/review-4%2F5%20stars-brightgreen.svg)

> Custom Neovim setup built on lazy.nvim (LazyVim-inspired layout, not the distribution).

## **:clipboard: Code Review Available**

A comprehensive code review has been completed for this configuration. Check out:
- **[REVIEW_SUMMARY.md](REVIEW_SUMMARY.md)** - Quick overview and key findings
- **[CODE_REVIEW.md](CODE_REVIEW.md)** - Detailed 400+ line analysis
- **[IMPROVEMENTS_CHECKLIST.md](IMPROVEMENTS_CHECKLIST.md)** - Actionable improvement items

---

## **:package: Main tools used**

- [x] Neovim
- [x] lazy.nvim

---

## Plugins Used

Below is a table listing the plugins included in this configuration, along with a brief description of their functionality:

| Plugin Name                            | Description                                                                 |
|----------------------------------------|-----------------------------------------------------------------------------|
| **nvim-cmp**                           | Completion plugin for Neovim, providing an extensible completion engine.    |
| **LuaSnip**                            | Snippet engine for Lua, integrated with nvim-cmp for snippet expansion.     |
| **nvim-lspconfig**                     | Configuration for Neovim's built-in LSP client.                             |
| **mason.nvim**                         | Manage LSP servers, DAP servers, and linters/formatters easily.            |
| **mason-lspconfig.nvim**               | Bridges Mason with lspconfig for automatic setup.                           |
| **nvim-treesitter**                    | Advanced syntax highlighting, folding, and other features using tree-sitter.|
| **telescope.nvim**                     | Fuzzy finder for Neovim, enhanced with git integration and more.            |
| **nvim-dap**                           | Debug Adapter Protocol client for Neovim.                                   |
| **nvim-dap-ui**                        | UI for nvim-dap to visualize debugging sessions.                            |
| **gitsigns.nvim**                      | Git signs for Neovim's sign column.                                         |
| **lualine.nvim**                       | A blazing fast and easy to configure statusline plugin.                     |
| **bufferline.nvim**                    | Tabline for Neovim that shows your buffers as tabs.                         |
| **toggleterm.nvim**                    | Manage and toggle multiple terminal windows within Neovim.                  |
| **indent-blankline.nvim**              | Adds indentation guides to all lines (not just empty ones).                 |
| **mini.surround**                      | Add, delete, or change surrounding delimiters with ease.                    |
| **mini.ai**                            | Text objects for Neovim, enhancing text manipulation.                       |
| **mini.pairs**                         | Auto pair brackets and other characters.                                    |
| **noice.nvim**                         | A plugin to enhance Neovim's cmdline, notifications, and more.              |
| **alpha-nvim**                         | Start screen for Neovim with customizable layout.                           |
| **nvim-spectre**                       | Search and replace across multiple files.                                   |
| **which-key.nvim**                     | Display key bindings in a popup when the leader key is pressed.             |
| **catppuccin/nvim**                    | A soothing pastel theme for Neovim.                                         |
| **rest.nvim**                          | HTTP requests directly from Neovim.                                         |
| **nvim-notify**                        | Notification system for Neovim.                                             |
| **sidekick.nvim**                      | Sidekick CLI and next-edit suggestions (Copilot LSP when NES is enabled).   |
| **nvim-web-devicons**                  | File icons for Neovim.                                                      |
| **trouble.nvim**                       | A pretty list for showing diagnostics, references, etc.                     |
| **todo-comments.nvim**                 | Highlight TODOs, FIXMEs, and other keywords in your code.                   |
| **vim-dadbod-ui**                      | UI for working with databases in Neovim.                                    |
| **conform.nvim**                       | Format your code with ease across different languages.                      |
| **neo-tree.nvim**                      | File explorer with git integration.                                         |
| **overseer.nvim**                      | Task runner for Neovim.                                                     |

## **:wrench: Developer usage**

### **Installation**

Clone content of this repository in your `.config/nvim` directory.

---

## **:handshake: Contributing**

- Fork it!
- Create your feature branch: `git checkout -b feature/my-new-feature`
- Commit your changes: `git commit -am 'Add some feature'`
- Push to the branch: `git push origin feature/my-new-feature`
- Submit a pull request

---

### **:heart: Show your support**

Please :star: this repository if you like it or this project helped you!Feel free to open issues or submit pull-requests to help me improving my work.

---

### **:scroll: Release history**

Check the [changelog](changelog.md).

---

### **:robot: Author**

_*Christian Ascone*_

> You can follow me on
[GitHub](https://github.com/christianascone)

---

License [Apache license 2.0](LICENSE).

