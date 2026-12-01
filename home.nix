{ ... }:

{
  imports = [
    ./app-config/gnome/gnome-dconf.nix
    ./app-config/gnome/gnome-extensions.nix
    ./app-config/nushell/nushell.nix
    ./app-config/carapace.nix
    ./app-config/starship.nix
    ./app-config/jj.nix
    ./app-config/git.nix
    ./app-config/rime/rime.nix
    ./themes/gtk3-themes.nix
    ./themes/qt-themes.nix
    ./fonts.nix
    ./mimeapps.nix
    ./packages.nix
    ./xdg.nix
  ];

  home.username = "berry";
  home.homeDirectory = "/home/berry";

  # 这是 Home Manager 首次接管用户环境时的版本，用来保持用户配置兼容。
  # 启用后不要随意跟随系统升级修改。
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
