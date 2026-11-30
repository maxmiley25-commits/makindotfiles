{
  description = "System flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    
    nixvim = {
       url = "github:nix-community/nixvim";
       inputs.nixpkgs.follows = "nixpkgs"; 
    };
    
    home-manager = {
       url = "github:nix-community/home-manager";
       inputs.nixpkgs.follows = "nixpkgs";
    }; 

  };
 
  outputs = { self, nixpkgs, nixvim, home-manager, ... }@inputs: {


  nixosConfigurations = {
   fruitsnacks = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs nixvim; };
      modules = [
       { nixpkgs.hostPlatform = "x86_64-linux"; }
   #    ./hardware-configuration.nix
       ./configuration.nix
         home-manager.nixosModules.home-manager
	 nixvim.nixosModules.nixvim  

   ({ pkgs, lib, ... }: {
      networking.hostName = "fruitsnacks";
      boot.loader.systemd-boot.enable = lib.mkForce true;
   })  

  {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.fruitsnacks = import ./home.nix;
      home-manager.backupFileExtension = "backup";
      home-manager.extraSpecialArgs = { inherit inputs; };
   }

   ];
};
};
};
}
