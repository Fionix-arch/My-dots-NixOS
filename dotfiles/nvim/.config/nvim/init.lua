require("config.options")
require("config.autocmds")
require("plugins")
require("config.keymaps")
-- function _G.term_popup_bottom()
--   local width = vim.o.columns
--   local height = math.floor(vim.o.lines * 0.3)
--
--   local buf = vim.api.nvim_create_buf(false, true)
--
--   vim.api.nvim_open_win(buf, true, {
--     relative = "editor",
--     width = width,
--     height = height,
--     row = vim.o.lines - height - 2,
--     col = 0,
--     style = "minimal",
--     border = "rounded",
--   })
--
--   vim.cmd("term")
--   vim.cmd("startinsert")
-- end
--
-- vim.api.nvim_create_user_command("TP", term_popup_bottom, {})
