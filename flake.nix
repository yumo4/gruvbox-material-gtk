{
  description = "Gruvbox Material GTK Theme and Icons";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    packages.${system} = {
      gruvbox-material-gtk = pkgs.stdenv.mkDerivation {
        pname = "gruvbox-material-gtk";
        version = "unstable";

        src = self;

        # Fixed-output: the store path depends only on this hash, so nixpkgs
        # updates never trigger a rebuild. If themes/ or icons/ change, set it
        # to pkgs.lib.fakeHash, build, and paste the hash nix reports.
        outputHashMode = "recursive";
        outputHash = "sha256-ddZHZYBbLlWb+PeVjsMODYDbv0aCAs2lRnCX+kakwmM=";

        dontBuild = true;
        # Nothing to fix up, and the broken-symlink check takes minutes on 40k icon links.
        dontFixup = true;

        installPhase = ''
          runHook preInstall

          mkdir -p $out/share/themes
          cp -r themes/* $out/share/themes/

          mkdir -p $out/share/icons
          cp -r icons/* $out/share/icons/

          runHook postInstall
        '';

        meta = {
          description = "Gruvbox Material theme for GTK and icons";
          license = pkgs.lib.licenses.mit;
        };
      };

      default = self.packages.${system}.gruvbox-material-gtk;
    };
  };
}
