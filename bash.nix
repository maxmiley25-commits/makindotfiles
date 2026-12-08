{ config, pkgs, ... }:{
programs.bash = {
shellAliases = {
  editnix = "nvim /home/fruitsnacks/makindotfiles/configuration.nix";
  editbash = "nvim /home/fruitsnacks/makindotfiles/bash.nix";
  editpack = "nvim /home/fruitsnacks/makindotfiles/packages.nix";
  editflake = "nvim /home/fruitsnacks/makindotfiles/flake.nix";
  edithypr = "nvim /home/fruitsnacks/makindotfiles/hypr/hyprland.conf";
  mypython = "cd /home/fruitsnacks/makindotfiles/sripts/python";
  files = "cd /home/fruitsnacks/makindotfiles";
  wallpapers = "cd /home/fruitsnacks/makindotfiles/wallpapers";
  update = "python /home/fruitsnacks/makindotfiles/scripts/python/update.py";
};

interactiveShellInit = ''
  source /home/fruitsnacks/makindotfiles/scripts/bash/connect.sh
'';
};
}
