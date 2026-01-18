{ pkgs, lib, config, inputs, ... }:

{
  cachix.enable = false;

  packages = [
    pkgs.git
    pkgs.opencode
    pkgs.go-task
    pkgs.nil
    pkgs.treefmt
  ];

  # Languages will be dynamically configured during project setup
  # This provides a default JavaScript environment for the template itself
  languages.javascript = {
    enable = true;
    package = pkgs.nodejs_latest;
  };

  # Treefmt will be configured during project setup
  # treefmt = {
  #   enable = true;
  #   programs.nixfmt.enable = true;
  #   programs.prettier.enable = true;
  # };

  # Git hooks for consistent workflow
  git-hooks = {
    enable = true;
    hooks = {
      treefmt.enable = true;
    };
  };

  # Interactive setup prompt for uninitialized projects
  enterShell = ''
    if [ ! -f ".project-initialized" ]; then
      echo "🚀 Welcome to your new project!"
      echo "This is a template repository that needs to be configured."
      echo ""
      echo "Run 'task setup' to start the interactive project configuration process."
      echo "This will use OpenCode + OpenSpec to guide you through project setup."
      echo ""
    fi
    
    echo "📋 Available tasks:"
    task --list
  '';

  # DevShell tasks can be defined here if needed
  # tasks = {
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };
}
