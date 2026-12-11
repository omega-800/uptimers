{
  description = "typst development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    {
      nixpkgs,
      self,
    }:
    let
      systems = nixpkgs.lib.platforms.unix;
      eachSystem =
        f:
        nixpkgs.lib.genAttrs systems (
          system:
          f (
            import nixpkgs {
              inherit system;
              config = { };
              overlays = [ ];
            }
          )
        );
    in
    {
      packages = eachSystem (pkgs: {
        typst-diff =
          let
            pname = "typst-diff";
            version = "0.1.0";
            src = pkgs.fetchFromGitHub {
              owner = "alexanderkoller";
              repo = pname;
              rev = "f941929c0f080da5edeca9d573faf7ff042316f7";
              hash = "sha256-brbsEvhTITI6h7UQNMGhdrLo6dnC7CBuVK8dKIcq/oo=";
            };
          in
          pkgs.rustPlatform.buildRustPackage {
            inherit pname version src;
            cargoHash = "sha256-/wFvQCOEaZ1ByWXQLJ5MztWn4BOm+ja7wFm8I0xqBkU=";
            doCheck = false;
            nativeBuildInputs = [ pkgs.pkg-config ];
            buildInputs = [ pkgs.openssl ];
          };
      });

      devShells = eachSystem (pkgs: {
        default = pkgs.mkShellNoCC {
          shellHook = ''
            unset SOURCE_DATE_EPOCH
          '';
          packages = with pkgs; [
            typst
            typstyle
            zathura
            gnumake
            self.packages.${pkgs.stdenv.hostPlatform.system}.typst-diff
          ];
        };
      });
    };
}
