{pkgs, ...}:
{
  home.packages = with pkgs; [
    numworks-epsilon
    numworks-udev-rules
  ];
}
