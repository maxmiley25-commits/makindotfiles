{ config, pkgs, osConfig, inputs, lib, ... }:{

  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };

  # Home Profile Parameters
  home.username = "fruitsnacks";
  home.homeDirectory = "/home/fruitsnacks";
  home.stateVersion = "25.05"; 

  # Cursor Config
#  home.pointerCursor = {
#    enable = false;
#    package = myCursor;
#    name = "Pokemon";
#    size = 48;
#    gtk.enable = true;
#    x11.enable = true;
#  };
 
  home.file = {
#    ".config/hypr/hyprsunset.conf".source = ./hypr/hyprsunset.conf;
    ".config/waybar".source = ./waybar; 
#    ".config/alacritty".source = ./alacritty;
#    ".config/ghostty/config".source = ./ghostty/config;
#    ".config/niri/config.kdl".source = ./niri/config.kdl;
    ".config/hypr/hyprland.conf".source = ./hypr/hyprland.conf;
  };

programs.freetube = {
   enable = true;
   settings = {
   allowDashAv1Formats = true;
   checkForUpdates     = false;
   defaultQuality      = "2160";
   baseTheme           = "black";
   hideHeaderLogo = true;
   hideLabelsSideBar = true;
   mainColor = "CatppuccinFrappeFlamingo";
    secColor = "CatppuccinFrappeBlue";
   };
};

#programs.ghostty.enable = true;
#programs.ghostty.settings = {};

wayland.windowManager.hyprland = {
package = null;
portalPackage = null;
enable = true;
configType = "hyprlang";
systemd.enable = false;
#extraConfig
};
  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}
