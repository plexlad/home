{
  config,
  ...
}: {
  age = {
    identityPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
    secrets = {
      spotify_client_id.file = ../../../secrets/spotify_client_id.age;
      spotify_client_secret.file = ../../../secrets/spotify_client_secret.age;
    };
  };
}
