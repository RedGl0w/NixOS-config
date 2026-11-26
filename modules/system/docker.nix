{...}:{
  virtualisation.docker = {
    enable = true;
  };
  users.users.redgl0w.extraGroups = [ "docker" ];
}
