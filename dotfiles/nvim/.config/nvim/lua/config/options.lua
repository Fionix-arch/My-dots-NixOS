local opt = vim.opt
local options = {
   number = true,
   relativenumber = true,
   softtabstop = 3,
   tabstop = 3,
	expandtab = true,
   shiftwidth = 3,
   wrap = true,
   linebreak = true,
   clipboard = "unnamedplus"
}
for k, v in pairs(options) do
  opt[k] = v
end
