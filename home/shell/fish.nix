{
  programs.fish = {
    enable = true;
    functions = {
      fish_greeting = "fastfetch"; # roda ao abrir um terminal (só em shells interativos)

      fc = {
        # `fc mensagem do commit`: commita tudo e envia para o GitHub
        description = "Commit e push do ~/flake";
        body = ''
          set -l msg (string join " " $argv)
          test -n "$msg"; or set msg "flake commit"
          git -C ~/flake add -A
          and git -C ~/flake commit -m "$msg"
          and git -C ~/flake push -u origin main
        '';
      };
    };

    interactiveShellInit = "fish_config theme choose Tracing"; # cores do tema (home/desktop/theme.nix)

    shellAliases.nrs = "git -C ~/flake add . && nh os switch"; # coloca tudo em stage (o flake só vê arquivos do git) e faz o rebuild
  };
}
