{ pkgs, lib, ... }:

{
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;

    settings = {
      "$schema" = "https://starship.rs/config-schema.json";
      add_newline = false;
      palette = "berry";

      format = ''
        $os$username$hostname''${custom.home}$directory$vcs$fill$rust$python$java$kotlin$xmake$nix_shell$time
         $shell''${custom.root}$character
      '';

      right_format = "$status$sudo$battery";

      palettes.berry = {
        os = "bright-black";
        closer = "foreground";
        pink = "magenta";
        cyan = "cyan";
        blue = "blue";
        yellow = "yellow";
      };

      os = {
        disabled = false;
        format = "[$symbol]($style)";
        style = "fg:os";
        symbols = {
          NixOS = " ";
          Linux = " ";
          Windows = " ";
          Macos = " ";
        };
      };

      username = {
        show_always = true;
        format = "[$user]($style)";
        style_user = "fg:yellow";
        style_root = "fg:pink";
      };

      hostname = {
        ssh_only = false;
        format = "[@$hostname]($style) ";
        style = "fg:yellow";
      };

      custom.home={
        description = "Home directory indicator";
        command = "printf '🏠'";
        when = "test \"$PWD\" = \"$HOME\"";
        format = "[$output](fg:pink) ";
        shell = [ "sh" ];
      };

      directory = {
        style = "fg:pink";
        truncation_symbol = "…/";
        truncate_to_repo = true;
      };

      vcs = {
        order = [ "jj" "git" ];
        jj_modules = "$jj_bookmark$jj_change$jj_status";
        git_modules = "$git_branch$git_commit$git_state$git_status";
      };

      jj_bookmark = {
        format = "[$symbol$bookmark(@$remote)$diverged( \\(+$overflow_count others\\))]($style) ";
        symbol = "󰊹 ";
        style = "fg:cyan";
      };

      jj_change = {
        format = "[@$change](bold fg:cyan)";
        change_hash_length = 7;
      };

      jj_status = {
        format = "[$all]($style) ";
        style = "fg:yellow";

        conflicted = "×";
        description_empty = "␣";

        added = "  $count";
        copied = "  $count";
        deleted = "  $count";
        modified = "  $count";
        renamed = "  $count";
      };

      git_branch = {
        format = "[$symbol$branch(:$remote_branch)]($style) ";
        style = "fg:cyan";
        symbol = "-";
      };

      git_commit = {
        format = "[ $hash$tag]($style) ";
        tag_disabled = false;
        tag_symbol = "  ";
      };

      git_state = {
        rebase = " ";
        merge = " ";
        revert = " ";
        cherry_pick = " ";
      };

      git_status = {
        style = "fg:yellow";
      };

      fill.symbol = " ";

      nix_shell.format = "[$state(\\($name\\))]($style) ";

      status = {
        disabled = false;
        format = "[got $symbol$status]($style)";
        style = "bold pink";
        map_symbol = true;
        pipestatus = true;
      };

      time = {
        disabled = false;
        format = "[at $time](fg:cyan)";
        time_format = "%-I:%M:%S%p";
      };

      shell = {
        disabled = false;
        format = "[$indicator ](fg:closer)";
      };

      custom.root = {
        description = "Root prompt marker";
        command = "printf 'Root! # '";
        when = "test $(id -u) -eq 0";
        format = "[$output](fg:pink)";
      };

      sudo = {
        disabled = false;
        format = "[ $symbol]($style)";
        symbol = " ";
      };

      battery = {
        disabled = false;
        format = "[ $symbol$percentage]($style)";
      };

      character = {
        success_symbol = "[](fg:closer)";
        error_symbol = "[](fg:pink)";
      };
    };
  };
}