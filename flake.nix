{
	description = " My flake is the bestest";

	inputs = {
		nixpkgs.url = "github:Nixos/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs =  { self, nixpkgs, home-manager, ... }: {
		nixosConfigurations = {
			nixos-chris = nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [
					./configuration.nix
					home-manager.nixosModules.home-manager{
						home-manager.useGlobalPkgs = true;
						home-manager.useUserPackages = true;
						home-manager.users.chris = import ./home.nix;
					}
				];
			};	
		};
	};
}
