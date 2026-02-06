
local M = {}

local state = { win = nil, buf = nil }

local function open_bottom_float_term()
  local width = vim.o.columns
  local height = math.floor(vim.o.lines * 0.3)

  if not (state.buf and vim.api.nvim_buf_is_valid(state.buf)) then
    state.buf = vim.api.nvim_create_buf(false, true) -- unlisted scratch
  end

  state.win = vim.api.nvim_open_win(state.buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = vim.o.lines - height - 2,
    col = 0,
    style = "minimal",
    border = "rounded",
  })

  -- Запускаем :terminal только если буфер ещё не terminal
  if vim.bo[state.buf].buftype ~= "terminal" then
    vim.cmd("terminal")
  end

  vim.cmd("startinsert")
end

function M.toggle()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_close(state.win, true)
    state.win = nil
  else
    open_bottom_float_term()
  end
end

function M.setup()
  -- normal-mode
  vim.keymap.set("n", "`", M.toggle, { silent = true, noremap = true, desc = "Toggle floating terminal" })

  -- terminal-mode (нужно выйти в normal, чтобы закрыть окно)
  vim.keymap.set("t", "`", function()
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true), "n", false)
    M.toggle()
  end, { silent = true, noremap = true, desc = "Toggle floating terminal" })
end

return M
