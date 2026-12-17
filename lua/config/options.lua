-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Use the system clipboard for yanks, deletes, and pastes.
-- This intentionally overrides LazyVim's SSH-aware clipboard default.
vim.opt.clipboard = "unnamedplus"

-- Route the active profile's AI suggestions into Blink. Copilot is only added
-- to Blink when the work profile is active; see lua/config/ai.lua.
vim.g.ai_cmp = require("config.ai").copilot

-- Tools and language runtimes installed in user-space for the Flatpak sandbox.
-- Keep this Flatpak-only so the config stays portable on hosts with system runtimes.
if vim.env.FLATPAK_ID then
  local data_home = vim.env.XDG_DATA_HOME or (vim.env.HOME .. "/.local/share")
  local user_bins = {
    data_home .. "/bin",
    data_home .. "/go/bin",
    data_home .. "/java/bin",
    data_home .. "/otp/bin",
    data_home .. "/elixir/bin",
    data_home .. "/ruby/bin",
    data_home .. "/php/bin",
    data_home .. "/julia/bin",
  }
  vim.env.PATH = table.concat(user_bins, ":") .. ":" .. vim.env.PATH
  vim.env.CARGO_HOME = vim.env.CARGO_HOME or (data_home .. "/cargo")
  vim.env.RUSTUP_HOME = vim.env.RUSTUP_HOME or (data_home .. "/rustup")
  vim.env.JAVA_HOME = vim.env.JAVA_HOME or (data_home .. "/java")
end
