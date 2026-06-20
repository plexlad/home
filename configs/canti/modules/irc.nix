{
  pkgs,
  inputs,
  ...
}: {
  programs.senpai = {
    enable = true;
    config = {
      address = "irc+insecure://soju:6667";
      nickname = "hypha";
      username = "hypha@senpai_thinkdeck";
      password-cmd = [ "pass-cli" "item" "view" "pass://Personal/soju/password" ];
    };
  };
}
