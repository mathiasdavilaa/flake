{
  config,
  osConfig,
  pkgs,
  lib,
  ...
}:
let
  nixfmt = lib.getExe pkgs.nixfmt;
  flake = "(builtins.getFlake \"${config.home.homeDirectory}/flake\")";
in
{
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
      "toml"
    ];

    userSettings = {
      theme = "Matugen"; # cores do wallpaper (matugen da pulsar), recarrega sozinho
      auto_update = false; # quem atualiza é o Nix
      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      ui_font_family = "Geist";
      ui_font_size = 15;
      buffer_font_family = "Geist Mono";
      buffer_font_size = 14;
      buffer_font_fallbacks = [ "Symbols Nerd Font Mono" ];
      ui_font_fallbacks = [ "Symbols Nerd Font Mono" ];
      buffer_line_height = "comfortable";
      # Interface enxuta: some o que não se usa, fica o que ajuda
      title_bar = {
        show_onboarding_banner = false;
        show_user_picture = false;
        show_sign_in = false;
      };
      toolbar = {
        breadcrumbs = true; # caminho/símbolo atual no topo do editor
        quick_actions = false;
        selections_menu = false;
      };
      tab_bar.show_nav_history_buttons = false;
      tabs = {
        file_icons = true;
        git_status = true; # nome da aba colorido conforme o git
        show_close_button = "hover";
        show_diagnostics = "errors"; # marca abas com erro
      };
      scrollbar = {
        show = "auto";
        cursors = false;
        selected_text = false;
        selected_symbol = false;
      };
      minimap.show = "never";
      gutter.folds = false; # dobrar código continua no atalho, sem as setas
      cursor_blink = false;
      show_whitespaces = "selection";
      soft_wrap = "none";
      collaboration_panel.button = false;
      notification_panel.button = false;
      outline_panel.button = false; # continua no Ctrl+Shift+B / paleta de comandos
      agent.button = false;
      close_panel_on_toggle = true;
      project_panel = {
        dock = "right";
        default_width = 280;
        git_status = true;
        auto_fold_dirs = true; # junta pastas com um único filho (src/main/...)
        scrollbar.show = "never";
      };
      git_panel.dock = "right";
      terminal = {
        font_family = "Geist Mono";
        font_size = 14;
        font_fallbacks = [ "Symbols Nerd Font Mono" ];
        working_directory = "current_project_directory";
        toolbar.breadcrumbs = false;
        blinking = "off";
      };
      # Funções úteis
      cli_default_open_behavior = "new_window";
      tab_size = 4;
      auto_signature_help = true; # mostra os parâmetros ao chamar uma função
      inlay_hints.enabled = true; # tipos inferidos inline (Rust)
      diagnostics.inline.enabled = true; # erro/aviso no fim da própria linha
      edit_predictions.mode = "subtle"; # sugestão só aparece ao segurar Alt
      use_smartcase_search = true;
      load_direnv = "direct"; # usa o ambiente do .envrc/nix develop do projeto
      file_scan_exclusions = [
        # padrão do Zed + saídas do Nix
        "**/.git"
        "**/.svn"
        "**/.hg"
        "**/.jj"
        "**/CVS"
        "**/.DS_Store"
        "**/Thumbs.db"
        "**/.classpath"
        "**/.settings"
        "**/.direnv"
        "**/result"
        "**/result-*"
      ];
      languages = {
        Nix = {
          tab_size = 2;
          language_servers = [
            "nixd"
            "!nil"
          ];
          formatter.external = {
            command = nixfmt;
            arguments = [ "-" ];
          };
          format_on_save = "on";
        };
        Rust.format_on_save = "on"; # rustfmt pelo rust-analyzer
      };
      lsp = {
        nixd = {
          binary.path = lib.getExe pkgs.nixd;
          settings = {
            # autocompletar opções do NixOS e do home-manager deste flake
            nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
            options = {
              nixos.expr = "${flake}.nixosConfigurations.${osConfig.networking.hostName}.options";
              home-manager.expr = "${flake}.nixosConfigurations.${osConfig.networking.hostName}.options.home-manager.users.type.getSubOptions []";
            };
          };
        };
        rust-analyzer = {
          binary.path = lib.getExe pkgs.rust-analyzer;
          initialization_options.check.command = "clippy"; # avisos do clippy ao salvar
        };
      };

      dap.CodeLLDB.binary = "${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb"; # debugger de Rust
    };
  };
}
