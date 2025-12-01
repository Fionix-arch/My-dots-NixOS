{ config, pkgs, ... }:

{

home-manager.users.Fion1x = { pkgs, ... }: 
{

  imports = [
    ./programs/swaync.nix
    ./programs/wlogout.nix
    ./programs/clock-rs.nix 
  ];
    home.username = "Fion1x";
   
    home.stateVersion = "25.05";
    
    home.pointerCursor = {
      gtk.enable = true; 
      package = pkgs.bibata-cursors; 
      name = "Bibata-Modern-Dark"; 
      size = 16; 
    };

    home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    };
    
    nixpkgs.config.allowUnfree = true;
    home.packages = with pkgs; [
       
      meslo-lgs-nf
      
      #WM
      wofi
      waybar
      hyprlock
      hypridle
      hyprshot
      hyprpicker
      pyprland
      hyprland-per-window-layout
      swww
      wl-clipboard
      slurp
      grim
      swappy
      lm_sensors
      acpi

      #gui-apps
      firefox
      google-chrome
#      discord
      telegram-desktop
      teams-for-linux
      obsidian
      obs-studio
      vscode
     
      #controlers
      networkmanagerapplet
      pavucontrol
      pulsemixer
      brightnessctl
      blueman

      #
      qalculate-gtk
      onlyoffice-bin
      xfce.thunar
      xfce.thunar-archive-plugin
      xfce.thunar-volman
      
      #cli/tui
      jq
      fd
      eza
      git
      fzf
      zip
      tmux
      dysk
      wget
      curl
      cmus
      cava
      btop
      kitty
      unzip
      rsync
      neovim
      zenity
      ripgrep
      usbutils
      neofetch
      starship
      exiftool
      tesseract
       
      #programings
      clang
      clang-tools
      cmake
      ninja
      gdb
   ];
  
   
    programs.zsh = {
  enable = true;
  enableCompletion = true;
  syntaxHighlighting.enable = true;
  
  # Инициализация powerlevel10k
  initExtra = ''
    eval "$(starship init zsh)"
    export EDITOR="nvim"
    export VISUAL="nvim"
  '';
  
  oh-my-zsh = {
    enable = true;
    
    plugins = [ "git" "z" "sudo" ];
  };
}; 
    
    xdg.userDirs = {
    enable = true;
    createDirectories = true;      
    download = "$HOME/Downloads";  
    documents = "$HOME/Documents";
    pictures = "$HOME/Pictures";
    music    = "$HOME/Music"; 
  };

/*    xdg.desktopEntries.Discord = {
  name = "Discord (Proxy)";
  exec = "env ALL_PROXY=\"socks5://127.0.0.1:2080\" discord %u";
  icon = "discord";
  categories = [ "Network" "InstantMessaging" ];
  terminal = false;
  }; 
*/
 
 
 
 
 
 
 


  gtk = {
  enable = true;
  theme = {
    name = "Gruvbox-Dark";
    package = pkgs.gruvbox-gtk-theme;
  };
  iconTheme = {
    name = "Papirus-Dark";
    package = pkgs.papirus-icon-theme;
  };
  };

 
};
}
