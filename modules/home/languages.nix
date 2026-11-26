{pkgs, ...}:
{
  home.packages = with pkgs; [
    nodejs

    python3
    
    rustc
    cargo
    # coq_8_20
    # (pkgs.coq_9_0.override { version = "9.0.0"; buildIde = true; })
    # rocq-core_9_1
    (
let
    rocqPkgs = rocqPackages_9_0;
    rocq = coq_9_0.override {
      buildIde = true;
    };
  in
  (symlinkJoin {
    name = "rocq-dev-env";
    buildInputs = [ makeWrapper ];
    paths = [
      rocq
      rocqPkgs.vsrocq-language-server
      rocqPkgs.rocq-core
    ];
    postBuild = ''
      LIB="${rocqPkgs.stdlib}/lib/coq/9.0/user-contrib"
      wrapProgram $out/bin/rocq \
        --set ROCQPATH $LIB
      wrapProgram $out/bin/vsrocqtop \
        --set ROCQPATH $LIB
      wrapProgram $out/bin/rocqide \
        --set ROCQPATH $LIB
    '';
  })
)
  ];

  # programs.nushell.shellAliases = {
  #   rocqi = "GTK_THEME=Adwaita rocqide";
  # };
}
