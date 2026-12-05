{ config, pkgs, inputs, ... }:{

nixpkgs.config.allowUnfree = true;
services.ratbagd.enable = true;

environment.systemPackages = with pkgs; [
	wayland
	hyprpaper
	git
	steam
	waybar
	kitty
	libreoffice
	lsd
	dtrx
	sioyek
	jdk17
	python3
	vite
	openjdk
	awww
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
	discord
	godot
];
	
}
