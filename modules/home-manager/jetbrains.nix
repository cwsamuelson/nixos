{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.jetbrains;
in
{
  options.jetbrains = {
    enable = mkEnableOption "jetbrains support";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      jetbrains-toolbox
      icu # in support of CLion..
    ];
  };
}
