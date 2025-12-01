{ pkgs, ... }:

{
  programs.nixvim = {
    enable = true;

    # какой "upstream" nixpkgs использовать
    package = pkgs.neovim;

    # основные настройки
    options = {
      number = true;
      relativenumber = true;
      tabstop = 4;
      shiftwidth = 4;
    };

    # плагины (модули nixvim)
    plugins = {
      treesitter.enable = true;
      lualine.enable = true;
      telescope.enable = true;
      gitsigns.enable = true;
      # ...
    };

    # LSP
    plugins.lsp = {
      enable = true;
      servers = {
        haskell-language-server.enable = true;
        lua-language-server.enable = true;
      };
    };

    # автодополнение
    plugins.cmp = {
      enable = true;
      sources = [ "nvim_lsp" "path" "buffer" ];
    };
  };
}

