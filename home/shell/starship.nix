{ inputs, lib, ... }:
{
  programs.starship = {
    enable = true;
    settings = {
      palette = "tracing"; # cores do tema tracing (nomes como "blue" usam a paleta dele)
      palettes = (lib.importTOML "${inputs.tracing}/ports/starship/tracing.toml").palettes; # starship não tem include
      add_newline = true; # linha em branco antes do prompt

      format = "($username$hostname )$directory$git_branch$git_status$nix_shell$line_break$status$character"; # só estes módulos, nesta ordem

      username = {
        # só aparece em SSH ou como root
        format = "[$user]($style)";
        style_user = "bold yellow";
        style_root = "bold red";
      };
      hostname = {
        ssh_only = true;
        format = "[@$hostname]($style)";
        style = "bold yellow";
      };

      directory = {
        style = "bold cyan";
        truncation_length = 3; # mostra no máximo 3 pastas
        truncate_to_repo = false; # não corta na raiz do repositório git
      };

      git_branch = {
        symbol = " ";
        format = "[$symbol$branch]($style) ";
        style = "bold purple";
      };
      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
        style = "bold red";
      };

      nix_shell = {
        # dentro de nix develop / nix-shell
        symbol = "❄ ";
        format = "[$symbol$state]($style) ";
        style = "bold blue";
        impure_msg = "nix";
        pure_msg = "nix pure";
      };

      status = {
        # código de saída quando o comando falha
        disabled = false;
        symbol = "✘ ";
        format = "[$symbol$status]($style) ";
        style = "bold red";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };
}
