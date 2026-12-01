{ ... }:

{
  programs.git = {
    enable = true;
    includes = [
      {
        condition = "gitdir:~/Projects/rainy/";
        contents = {
          core.sshCommand = "ssh -i ~/.ssh/id_ed25519_rainy";
        };
      }
    ];
  };
}
