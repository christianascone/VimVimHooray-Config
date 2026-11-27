AGENTS
======

Purpose
-------
Instructions for agentic coding assistants working in this repository: a
**custom Neovim configuration** built on **lazy.nvim** (one spec file per plugin
under `lua/plugins/`). It is *inspired by* LazyVim-style layout and naming, but
**does not** depend on the LazyVim distribution plugin.

Quick Index
-----------
- Build / sync commands
- Formatting and linting
- Code style (Lua)
- Repository layout
- Headless / environment notes
- Domain areas (LSP, DAP, Mason)
- Commit guidance

1) Build / Sync Commands
------------------------
- Interactive Neovim: `nvim`
- Install or update plugins (interactive): `:Lazy sync` (or `:Lazy`)
- Headless plugin sync (automation / CI):
  - `nvim --headless -c "lua require('lazy').sync()" -c "qa!"`

Notes
- Plugin versions are recorded in `lazy-lock.json`. Do not hand-edit the lock
  file; use Lazy after changing specs.
- Many tasks need plugins installed; run headless `lazy.sync()` before
  headless checks that load plugin code.

2) Tests
--------
- No `tests/` directory or test runner in this checkout.
- If tests are added later, prefer Plenary + busted under `tests/spec/`.
- Example (future): `nvim --headless -c "PlenaryBustedFile tests/spec/foo_spec.lua" -c "qa!"`

3) Formatting & Linting
-----------------------
- **Lua**: [Stylua](https://github.com/JohnnyMorganz/Stylus) is the source of truth.
  Config: `stylua.toml` (2 spaces, 120 columns).
  - Whole repo: `stylua . --config-path stylua.toml`
  - One file: `stylua path/to/file.lua --config-path stylua.toml`
- **In-editor**: `conform.nvim` formats on save by filetype (`lua` → stylua,
  `java` → google-java-format, `php` → pint, etc.). See `lua/plugins/conform.lua`.
- For agent edits to **`.lua` files**, run Stylua before commit even when Conform
  exists in the editor config.
- **Lua LS**: `.luarc.json` and `.neoconf.json` configure diagnostics (e.g. `vim`
  global).

4) Code Style (Lua + Neovim)
----------------------------
- Language: Lua. Keep modules small; follow layout under `lua/`.
- Indentation: 2 spaces (Stylua).
- Prefer `if not x then` over redundant nil checks unless nil is meaningful.

File organization
- `init.lua` — options, bootstrap lazy.nvim, then `require("config.keymaps")`,
  `require("config.autocmds")`, `require("config.lsp-cleanup")`.
- `lua/config/*` — keymaps, autocmds, LSP cleanup, shared `require("config")`
  (icons and small defaults in `lua/config/init.lua`).
- `lua/plugins/*` — each file returns a lazy.nvim spec table or array of specs;
  loaded via `{ import = "plugins" }` in `init.lua`.
- `lua/util/*` — helpers (`require("util")` → `lua/util/init.lua`).
- `after/` — Neovim standard after-directory (e.g. `after/lsp/copilot.lua`,
  `after/queries/blade/` for Treesitter queries).
- `snippets/` — VS Code–style snippet definitions (`package.json` + `*.json`).

Naming
- Plugin filenames: kebab-case (`nvim-lspconfig.lua`).
- Requires: dot paths (`require("plugins.foo")` is wrong — use lazy import or
  `require("util.dap-java")` for `lua/util/dap-java.lua`).
- Locals: snake_case; match external APIs when required.

Modules
- Export with `local M = {}` … `return M`.
- Avoid new globals; `vim.g` / leader in `init.lua` is intentional.
- Use `pcall(require, …)` for optional plugins; use `vim.notify(..., ERROR)` on
  failures in autocmds/callbacks.

5) lazy.nvim Conventions
------------------------
- Prefer lazy-loading via `event`, `cmd`, `ft`, or `keys` when it fits existing
  patterns in neighboring plugin files.
- Keep `opts` and `config` functions focused; match style of the file you edit.

6) Headless / Environment
-------------------------
- `init.lua` sets `vim.env.XDG_DATA_HOME` from `os.getenv("XDG_DATA_HOME")`. If
  the variable is unset in the shell, behavior depends on Neovim defaults — for
  CI/scripts, **export `XDG_DATA_HOME` explicitly** (e.g. a temp or project data
  dir) before headless runs.
- No `.github/workflows` in this repo; there is no in-tree CI gate — local Stylua
  and manual Neovim verification are the practical checks.

7) AI / Editor Rules
--------------------
- **`.github/copilot-instructions.md`**: not present in this repository. Do not
  assume Copilot-specific paths; use this `AGENTS.md` and `README.md` instead.
- **`.cursor/rules/` / `.cursorrules`**: not present. If added, summarize them
  here in a short subsection.
- Keep AI guidance in sync: when changing workflow commands or layout, update
  this file in the same PR/commit when the change is meant for agents.

8) Domain Notes (common edit areas)
-----------------------------------
- **Mason**: `lua/plugins/mason.lua` — ensure_installed for formatters and LSP
  packages (e.g. jdtls, java-debug-adapter, java-test).
- **LSP / Java**: `lua/plugins/nvim-lspconfig.lua` — jdtls via `FileType` java
  autocmd, bundles for debug/test, `jdtls.setup_dap` on attach.
- **DAP**: `lua/plugins/nvim-dap.lua`, `lua/plugins/mason-nvim-dap.lua`;
  Java-specific stop/toggle logic in `lua/util/dap-java.lua` (F5 start/stop,
  orphan JVM cleanup). Do not reintroduce deprecated `dap.ext.vscode.load_launchjs`.
- **Legacy LazyVim references**: Some comments and `lua/util/ui.lua` still mention
  `lazyvim.config`; LazyVim is **not** installed. Prefer `require("config")` for
  icons. Fixing stray `lazyvim` requires is a separate cleanup, not required for
  unrelated agent tasks.

9) Commit and PR Guidance
-------------------------
- Small, focused commits.
- Run Stylua on touched `.lua` files before commit.
- Do not commit unless the user asks (per project preference for agents with
  git access).

Appendix: Files of Interest
---------------------------
| Path | Role |
|------|------|
| `init.lua` | Bootstrap, options, lazy setup, config requires |
| `lazy-lock.json` | Pinned plugin revisions |
| `stylua.toml` | Lua formatter config |
| `changelog.md`, `bump_version.sh` | Release notes / version bump helper |
| `README.md` | Human-facing overview (some labels still say "LazyVim"; tree is lazy.nvim-only) |

Maintenance
-----------
When repository facts change (new util module, removed Copilot doc, Mason package
renames, DAP workflow), update this file in the same change set so agents do not
rely on stale commands or paths.