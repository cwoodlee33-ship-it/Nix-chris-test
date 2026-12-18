{config, pkgs, ...}: {
	home.username = "chris";
	home.homeDirectory = "/home/chris";
	home.stateVersion = "26.11";
	
	home.packages = with pkgs; [
		ripgrep
		htop
	];
#	program.git = {
#		enable  = true;
#		userName = "chris";
#		userEmail = "cwoodlee33@gmail.com";
#	};
	programs.home-manager.enable = true;
}
