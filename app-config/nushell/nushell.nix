{ pkgs, lib, ... }:

{
  programs.nushell = {
    enable = true;

    settings.show_banner = false;

    configFile.source = ./config.nu;
    envFile.source = ./env.nu;
  };
}