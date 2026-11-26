{pkgs, ...}:
{
  stylix = {
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/ayu-dark.yaml";
    polarity = "dark";

    # targets.gtk.enable = true;
    # targets.gtksourceview.enable = true;
  };
}
