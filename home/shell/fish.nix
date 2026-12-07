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

    interactiveShellInit = "test -e ~/.config/fish/themes/Matugen.theme; and fish_config theme choose Matugen"; # cores por nome ANSI, escritas pelo matugen da pulsar

    shellAliases.nrs = "git -C ~/flake add . && nh os switch"; # coloca tudo em stage (o flake só vê arquivos do git) e faz o rebuild
  };
}
