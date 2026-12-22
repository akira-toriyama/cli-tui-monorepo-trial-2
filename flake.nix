{
  description = "furrow and ridge";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        rev = self.rev or self.dirtyRev or "unknown";
        line = { name, dir, module, version, vendorHash }: pkgs.buildGoModule {
          pname = name;
          inherit version vendorHash;
          src = ./. + "/${dir}";
          ldflags = [ "-s" "-w" "-X ${module}/internal/version.Version=${version}" "-X ${module}/internal/version.Commit=${rev}" ];
          subPackages = [ "cmd/${name}" ];
          meta.mainProgram = name;
        };
        repo = "github.com/akira-toriyama/cli-tui-monorepo-trial-2";
      in
      {
        packages = rec {
          default = furrow;
          furrow = line {
            name = "furrow"; dir = "apps/cli"; module = "${repo}/apps/cli/v12"; version = "12.0.0";
            vendorHash = "sha256-eY7ooD9Ub4k/TYbNTvoHDR1fPnJrJmcKYrZR5tE0I+U=";
          };
          ridge = line {
            name = "ridge"; dir = "apps/tui"; module = "${repo}/apps/tui"; version = "0.1.0";
            vendorHash = "sha256-NCj6wRuZF4AdSyVrc5dPMjM7cA4ycPGyhYkeQOjVwqE=";
          };
        };
      });
}
