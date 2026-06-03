{pkgs, ...}:
{
  programs.nix-ld = {
    enable = true;
    libraries = (
      with pkgs; [
        expat
        nss
    		nspr
				mesa
				libgbm	
    		atk
    		at-spi2-atk
    		cups
    		dbus
    		gtk3
    		libdrm
    		mesa
    		pango
    		cairo
    		glib
				libxkbcommon
				alsa-lib
				gsettings-desktop-schemas

				libX11
    		libXcomposite
    		libXcursor
    		libXdamage
    		libXext
    		libXfixes
    		libXi
    		libXrandr
    		libXrender
    		libXScrnSaver
    		libXtst
				libxcb
      ]
    );
  };
}
