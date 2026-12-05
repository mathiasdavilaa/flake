# Depois do primeiro rebuild: `rustup default stable` (baixa o toolchain em ~/.rustup)
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    rustup # cargo, rustc, rustfmt, clippy e rust-analyzer vêm dos toolchains dele
    gcc # linker (cc) usado pelo rustc
  ];

  home.sessionPath = [ "$HOME/.cargo/bin" ]; # binários do `cargo install`
}
