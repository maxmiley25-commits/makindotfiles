{ config, pkgs, ... }:{
programs.bash = {
shellAliases = {
  editnix = "nano /home/fruitsnacks/makindotfiles/configuration.nix";
  editbash = "nano /home/fruitsnacks/makindotfiles/bash.nix";
  editpack = "nano /home/fruitsnacks/makindotfiles/packages.nix";
  editflake = "nano /home/fruitsnacks/makindotfiles/flake.nix";
  edithypr = "nano /home/fruitsnacks/makindotfiles/hypr/hyprland.conf";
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
