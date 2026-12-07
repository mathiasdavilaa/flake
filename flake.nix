{
  description = "mad's flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    import-tree.url = "github:denful/import-tree"; # importa todos os .nix de uma pasta

    sysc-greet = {
      url = "github:Nomadcxx/sysc-greet"; # tela de login
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak?ref=v0.8.0"; # flatpaks declarativos

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    tracing = {
      url = "github:mathiasdavilaa/tracing-theme"; # meu tema (ports prontos para cada app)
      flake = false;
    };

    tuimessenger.url = "github:whyyor/tuimessenger"; # WhatsApp, Telegram, Slack, Signal... no terminal

    pulsar = {
      url = "github:mathiasdavilaa/pulsar"; # minha shell (quickshell)
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      forAllSystems = nixpkgs.lib.genAttrs [ "x86_64-linux" ];
    in
    {
      nixosConfigurations = import ./hosts { inherit self inputs; };

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt); # nix fmt
    };
}
