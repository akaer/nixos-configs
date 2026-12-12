{ pkgs, ... }:
{
  xdg.configFile."opencode/opencode.jsonc".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    mcp.servers = {
      rea = {
        type = "local";
        command = [
          "${pkgs.nodejs_26}/bin/npx"
          "-y"
          "-p"
          "rea-agents@6.10.1"
          "rea"
          "mcp"
        ];
        environment.JAVA_HOME = "${pkgs.javaPackages.compiler.temurin-bin.jdk-21}";
      };
      context7 = {
        type = "remote";
        url = "https://mcp.context7.com/mcp";
      };
    };
    plugins = [ "@dietrichgebert/ponytail" ];
  };

  xdg.configFile."opencode/cli.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/v2/cli.json";
    theme.name = "nord";
    diffs.wrap = "word";
    session = {
      sidebar = "auto";
      scrollbar = false;
      thinking = "hide";
    };
    animations = true;
  };

  xdg.configFile."opencode/skills" = {
    source = ./opencode-skills;
    recursive = true;
  };
}
