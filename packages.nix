{ config, pkgs, inputs, ... }:{

nixpkgs.config.allowUnfree = true;
services.ratbagd.enable = true;

environment.systemPackages = with pkgs; [
	wayland
	hyprpaper
	git
	vesktop
	steam
	waybar
	kitty
	libreoffice-fresh
	lsd
	dtrx
	sioyek
	jdk17
	python3
	vite
	openjdk
	swww
	exercism
	live-server
	maven
	gradle
	spring-boot-cli
	#postgresql
	rofi
	networkmanagerapplet
	networkmanager
	piper
	ghostty
	
];
	
}
