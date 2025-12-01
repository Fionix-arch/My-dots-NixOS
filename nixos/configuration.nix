{ config, lib, pkgs, ... }:

{
  imports =
    [
      (builtins.fetchTarball {
      url = "https://github.com/nix-community/home-manager/archive/release-25.05.tar.gz";
      } + "/nixos")
      ./hardware-configuration.nix
      ./home-manager/default.nix    
    ];

  
    
  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://fion1x.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "fion1x.cachix.org-1:Tra5Ss8fD63W795QN8zFtuqBEBVpMW3njbkYN8HHz74="
    ];
    trusted-users = [ "root" "Fion1x" ];
  };
  
  programs.xfconf.enable = true;  
 
    
  

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos";
  networking.wireless.iwd.enable = true;
  #networking.networkmanager.enable = true; 
  #networking.networkmanager.wifi.backend = "iwd"; 
  
  time.timeZone = "Asia/Novosibirsk";
  services.flatpak.enable = true;
  programs.hyprland = {
    enable = true;
    xwayland.enable = true; # опционально
  };
  services.displayManager.sddm = {
	enable = true;
	wayland.enable = true;
};

services.displayManager.defaultSession = "hyprland";












    hardware.bluetooth.enable = true;		
    services.pipewire.enable = true;
    services.pipewire.alsa.enable = true;
    services.pipewire.alsa.support32Bit = true;
    services.pipewire.pulse.enable = true;
    services.blueman.enable = true;


 nixpkgs.config.allowUnfree = true;
 hardware.graphics.enable = true;
 
 services.xserver.videoDrivers = [ "nvidia"];
 hardware.nvidia = {

   package = config.boot.kernelPackages.nvidiaPackages.stable;

   modesetting.enable = true;

   powerManagement.enable = false;

   prime.offload.enable = false;

   open = false;
 };
 
   programs.steam = {
  enable = true;
  remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
  dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
};
 
   programs.nekoray = {
     enable = true;
     tunMode.enable = true;
   };






   xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland pkgs.xdg-desktop-portal-gtk ];
  };
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";  
    };

  
 
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };
 
  
  
  services.tumbler.enable = true;
    
  users.users.Fion1x = {
  isNormalUser = true; 
  packages = with pkgs; [gns3-gui];
  extraGroups = [ "wheel" "video" "audio" ];
  };
  fonts.fontDir.enable = true;
  hardware.usb-modeswitch.enable = true;
  
  

  environment.systemPackages = with pkgs; [
     
     #venv
     devenv
     direnv
     
     #systems
     iwd
     usb-modeswitch
     proxychains
     cron 
     file-roller
     cachix
    
     #depencides
     qt5.qtquickcontrols2
     qt5.qtgraphicaleffects

     #teach
     digital     

     nekoray
     prismlauncher
     
     #fonts
     nerd-fonts.fira-code
     nerd-fonts.droid-sans-mono
     nerd-fonts.noto
     nerd-fonts.hack
     nerd-fonts.ubuntu
     nerd-fonts.symbols-only
     noto-fonts
     noto-fonts-cjk-sans
     noto-fonts-emoji
     font-awesome 
     
    
     #themes
     pywal
     pywalfox-native
     sddm-astronaut
     gruvbox-gtk-theme
     papirus-icon-theme
     material-design-icons
     bibata-cursors
     materia-theme
     qogir-icon-theme

    (pkgs.writeTextDir "share/wayland-sessions/hyprland.desktop" ''
      [Desktop Entry]
      Name=Hyprland
      Comment=Tiling Wayland compositor
      Exec=${pkgs.hyprland}/bin/Hyprland
      Type=Application
      DesktopNames=Hyprland
    '')

    (pkgs.stdenv.mkDerivation {
      name = "simple-sddm-theme";
      src = pkgs.fetchFromGitHub {
        owner = "JaKooLit";
        repo = "simple-sddm";
        rev = "afd038e57f8c678a14adf3fd9407a44dde5a660b";
        sha256 = "sha256-N04pHKLge228dQDFD1jAAymUf8BUg1N+CX9+91DMHvY=";
      };
      installPhase = ''
        mkdir -p $out/share/sddm/themes/simple-sddm
        cp -r * $out/share/sddm/themes/simple-sddm
      '';
    })
     ];

  /*environment.etc."sddm/themes/simple-sddm".source =
    pkgs.fetchFromGitHub {
      owner = "JaKooLit";
      repo = "simple-sddm";
      rev = "main"; # можно зафиксировать коммит, чтобы не обновлялось случайно
      sha256 = "sha256-N04pHKLge228dQDFD1jAAymUf8BUg1N+CX9+91DMHvY="; # заменишь на актуальный
    }; */
     
  fonts.packages = with pkgs; [
     nerd-fonts.code-new-roman
  ];

 
  nix.settings.experimental-features = ["nix-command" "flakes"];

  system.stateVersion = "25.05"; 


}

