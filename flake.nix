{
  description = "furrow and ridge — each line's flake is apps/<line>/flake.nix";
  inputs.cli.url = "path:./apps/cli";
  inputs.tui.url = "path:./apps/tui";
  outputs = { self, cli, tui }: {
    packages = builtins.mapAttrs (system: p: {
      default = p.default;
      furrow = p.default;
      ridge = tui.packages.${system}.default;
    }) cli.packages;
  };
}
