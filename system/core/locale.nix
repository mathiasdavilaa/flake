{
  time.timeZone = "America/Sao_Paulo";

  i18n = {
    defaultLocale = "en_US.UTF-8"; # sistema e mensagens em inglês
    extraLocaleSettings = builtins.listToAttrs (
      # data, hora, moeda e medidas no padrão brasileiro
      map
        (name: {
          inherit name;
          value = "pt_BR.UTF-8";
        })
        [
          "LC_ADDRESS"
          "LC_IDENTIFICATION"
          "LC_MEASUREMENT"
          "LC_MONETARY"
          "LC_NAME"
          "LC_NUMERIC"
          "LC_PAPER"
          "LC_TELEPHONE"
          "LC_TIME"
        ]
    );
  };
}
