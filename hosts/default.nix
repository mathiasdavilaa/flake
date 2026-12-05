{ self, inputs, ... }:
let
  username = "mad";
in
{
  nixos = inputs.nixpkgs.lib.nixosSystem {
    # mesmo nome do hostname: nh e nixos-rebuild acham sozinhos
    specialArgs = { inherit self inputs username; };
    modules = [
      ./desktop
      "${self}/system"
      "${self}/home"
    ];
  };
}
