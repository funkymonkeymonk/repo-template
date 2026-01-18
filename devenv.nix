{ pkgs, lib, config, inputs, ... }:

{
  cachix.enable = false;

  packages = [
    pkgs.git
    pkgs.opencode
    pkgs.go-task
    pkgs.nil
  ];

  languages.javascript = {
    enable = true;
  };

  # https://devenv.sh/basics/
  enterShell = ''
    task --list
  '';

  # https://devenv.sh/tasks/
  # tasks = {
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };
}
