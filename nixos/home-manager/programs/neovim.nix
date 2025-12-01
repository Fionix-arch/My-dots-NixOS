{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    vimAlias = true;
  };

  home.packages = with pkgs; [
    clang
    clang-tools   # clangd, clang-format
    cmake
    ninja
    gdb
  ];

  # кладём конфиги прямо в ~/.config/nvim
  home.file = {
    ".config/nvim/init.lua".text = ''
      -- Bootstrap lazy.nvim
      local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
      if not vim.loop.fs_stat(lazypath) then
        vim.fn.system({
          "git", "clone", "--filter=blob:none",
          "https://github.com/folke/lazy.nvim.git",
          "--branch=stable", lazypath,
        })
      end
      vim.opt.rtp:prepend(lazypath)

      require("lazy").setup("plugins")
    '';

    ".config/nvim/lua/plugins/init.lua".text = ''
      return {
        -- LSP
        { "neovim/nvim-lspconfig",
	  
          config = function()
             local lspconfig = require("lspconfig")
    	     lspconfig.clangd.setup {}
          end        
	  },

        -- Автодополнение
        { "hrsh7th/nvim-cmp",
          dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
          },
          config = function()
            local cmp = require("cmp")
            cmp.setup {
              snippet = {
                expand = function(args) require("luasnip").lsp_expand(args.body) end,
              },
              mapping = cmp.mapping.preset.insert({
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<CR>"] = cmp.mapping.confirm { select = true },
              }),
              sources = cmp.config.sources({
                { name = "nvim_lsp" },
                { name = "buffer" },
                { name = "path" },
              }),
            }
          end
        },

        -- Подсветка
        { "nvim-treesitter/nvim-treesitter",
          build = ":TSUpdate",
          config = function()
            require("nvim-treesitter.configs").setup {
              ensure_installed = { "cpp", "c", "lua" },
              highlight = { enable = true },
            }
          end
        },

        -- UI
        { "nvim-lualine/lualine.nvim",
          config = function() require("lualine").setup() end
        },
        { "nvim-telescope/telescope.nvim",
          dependencies = { "nvim-lua/plenary.nvim" },
          config = function() require("telescope").setup() end
        },
      }
    '';
  };
}

