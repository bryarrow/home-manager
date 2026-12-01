{ ... }:

{
  xdg.configFile."jj/config.toml" = {
    text = ''
      #:schema https://docs.jj-vcs.dev/latest/config-schema.json

      [user]
      name = "bryarrow"
      email = "berry.cn@outlook.com"

      [[--scope]]
      --when.repositories = ["~/Projects/rainy"]

      [--scope.user]
      name = "Rainy-day-y"
      email = "rainy.daily@outlook.com"
    '';
  };
}
