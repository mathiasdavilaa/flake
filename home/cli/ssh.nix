{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false; # sem os padrões antigos do home-manager

    matchBlocks."*" = {
      addKeysToAgent = "yes"; # guarda a chave no ssh-agent no primeiro uso
      checkHostIP = true;
      compression = false;
      controlMaster = "no";
      controlPath = "~/.ssh/master-%r@%n:%p";
      controlPersist = "no";
      hashKnownHosts = true; # esconde os nomes dos hosts no known_hosts
      identitiesOnly = true; # só tenta a chave definida abaixo
      forwardAgent = false;
      forwardX11 = false;
      forwardX11Trusted = false;
      serverAliveInterval = 60; # mantém a conexão viva (segundos)
      serverAliveCountMax = 3;
      userKnownHostsFile = "~/.ssh/known_hosts";
      identityFile = "~/.ssh/id_ed25519";
    };

    includes = [ "~/.ssh/config.d/*" ]; # hosts extras fora do repositório
  };

  services.ssh-agent.enable = true;
}
