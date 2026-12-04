{ pkgs, users, nixos-wsl, ... }: {
  imports = [
    nixos-wsl.nixosModules.default
    # ??
    #nixos-wsl.nixosModules.wsl
  ];

  # WSL has no physical display; GUI apps go through WSLg, not an in-VM Xorg stack.
  services.xserver.enable = false;

  wsl = {
    enable = true;
    #nativeSystemd =
    defaultUser = (builtins.head users).username;
    interop.includePath = true;
    wslConf = {
      boot = {
        systemd = true;
      };
      automount = {
        options = "metadata,uid=1000,gid=1000";
        root = "/mnt";
      };
    };
    useWindowsDriver = true;
    usbip.enable = true;
  };
}
