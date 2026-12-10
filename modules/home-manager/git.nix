{ config, lib, pkgs, user, ... }:
with lib;
let
  cfg = config.git;
in
{
  options.git = {
    enable = mkEnableOption "Git configuration";
  };

  config = mkIf cfg.enable {
    programs = {
      git = {
        enable = true;

        signing = {
          key = "4CB9 9252 10D5 D929 6812  1D30 1D81 2756 8D7B 05FF";
          signByDefault = true;
        };

        settings = {
          init.defaultBranch = "main";

          grep = {
            lineNumber = "true";
            fullName = "true";
          };

          user = {
            name = user.name;
            email = user.email;
            signingkey = "4CB9 9252 10D5 D929 6812  1D30 1D81 2756 8D7B 05FF";
          };

          commit.gpgsign = true;

          aliases = {
            root = "rev-parse --show-toplevel";
            st = "status";
            co = "checkout";
            uncommit = "reset --soft HEAD^";
            discard = "reset HEAD --hard";

            # this <action>-<intent> style makes commands organized discoverable by tab-complete

            log-graph = "log --graph --abbrev-commit --date=relative --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr)%Creset'";

            diff-all = "!\"for name in $(git diff --name-only $1); do git difftool -y $1 $name & done\"";
            diff-changed = "diff --name-status -r";
            diff-stat = "diff --stat --ignore-space-change -r";
            diff-staged = "diff --cached";
            diff-upstream = "!git fetch origin && git diff main origin/main";
            diff-words = "diff --color-words='[^[:space:]]|([[:alnum:]]|UTF_8_GUARD)+'";
          };
        };

        lfs.enable = true;

        ignores = [
          ".devenv"
          # "build"
          ".conan"
          ".direnv"
        ];
      };

      difftastic = {
        enable = true;

        git = {
          enable = true;
          diffToolMode = true;
        };

        options = {
          background = "dark";
          color = "auto";
          display = "side-by-side";
        };
      };

      lazygit.enable = true;
    };

    home.packages = with pkgs; [
      tig
    ];
  };
}
