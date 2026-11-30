{ config, pkgs, ... }:{
programs.bash = {
shellAliases = {
	editnix = "sudo nano ~/makindotfiles/configuration.nix";
	editbash = "sudo nano ~/makindotfiles/bash.nix";
	editpack = "sudo nano ~/makindotfiles/packages.nix";
	editflake = "sudo nano ~/makindotfiles/flake.nix";
	edithypr = "sudo nano ~/makindotfiles/hypr/hyprland.conf";
	updatenix = "sudo nixos-rebuild switch --flake .#fruitsnacks";
	rofi = "rofi -show drun";
};
};
}
