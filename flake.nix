{
  description = "Development environment for Japanese LuaLaTeX documents";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    {
      devShells = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.texlive.combined.scheme-full
              pkgs.gnumake
            ];
            # mkShellが設定する値があると\todayが1980年1月1日になる
            shellHook = ''
              unset SOURCE_DATE_EPOCH
            '';
          };
        });
    };
}
