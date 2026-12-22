{
  # ridge — `nix run "github:akira-toriyama/furrow?dir=apps/tui"`.
  #
  # After a go.sum change run `sh scripts/repin-vendorhash.sh`: it writes both the
  # vendorHash and the stamp below.
  #
  # go.sum sha256: affe3e5db4e1540d7bfad09739288bb952fae6e4a34def010f0ce5ad34648495
  description = "TUI for a furrow board";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        # A flake has no tag at eval time, so the release-prep change bumps this;
        # util/scripts/check-release-pin.sh holds the released tag to it.
        version = "0.1.0";
        # The nix store src has no .git, so version.Resolve's VCS-stamp fallback
        # finds nothing; stamp Commit explicitly from the flake's own revision
        # (dirtyRev when the tree is uncommitted) so `ridge -version` isn't blank.
        rev = self.rev or self.dirtyRev or "unknown";
      in
      {
        packages.default = pkgs.buildGoModule {
          pname = "ridge";
          inherit version;
          src = ./.;
          vendorHash = "sha256-NCj6wRuZF4AdSyVrc5dPMjM7cA4ycPGyhYkeQOjVwqE=";
          ldflags = [
            "-s" "-w"
            "-X github.com/akira-toriyama/cli-tui-monorepo-trial-2/apps/tui/internal/version.Version=${version}"
            "-X github.com/akira-toriyama/cli-tui-monorepo-trial-2/apps/tui/internal/version.Commit=${rev}"
          ];
          subPackages = [ "cmd/ridge" ];
          meta = with pkgs.lib; {
            description = "TUI for a furrow board";
            homepage = "https://github.com/akira-toriyama/furrow";
            license = licenses.mit;
            mainProgram = "ridge";
          };
        };

        apps.default = flake-utils.lib.mkApp {
          drv = self.packages.${system}.default;
          name = "ridge";
        };

        devShells.default = pkgs.mkShell {
          # go (not a pinned go_1_xx): nixpkgs removed EOL go versions; go.mod's
          # 1.26.0 floor is satisfied by any current toolchain (GOTOOLCHAIN=local).
          packages = [ pkgs.go pkgs.golangci-lint pkgs.goreleaser ];
        };
      });
}
