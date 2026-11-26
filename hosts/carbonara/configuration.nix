{ config, lib, pkgs, inputs, ... }:
{
  # TODO : maybe change to use options in modules ?
  imports = [
    inputs.stylix.nixosModules.stylix
    ./hardware-configuration.nix
    ../../modules/system/bootloader.nix
    ../../modules/system/bluetooth.nix
    ../../modules/system/docker.nix
    ../../modules/system/gc.nix
    ../../modules/system/keyd.nix
    ../../modules/system/local.nix
    ../../modules/system/nix-ld.nix
    ../../modules/system/networking.nix
    ../../modules/system/printscan.nix
    ../../modules/system/sops.nix
    
    ../../modules/system/desktop/gnome.nix
    ../../modules/system/desktop/ly.nix
    ../../modules/system/desktop/niri.nix
    ../../modules/system/desktop/sound.nix
    ../../modules/system/steam.nix
    ../../modules/system/desktop/stylix.nix
  ];

  home-manager.users.redgl0w = {
    imports = [
      inputs.noctalia.homeModules.default
      ../../modules/home/base.nix
      ../../modules/home/c.nix
      ../../modules/home/calculators.nix
      ../../modules/home/communication.nix
      ../../modules/home/editor.nix
      ../../modules/home/firefox.nix
      ../../modules/home/git.nix
      ../../modules/home/hdl.nix
      ../../modules/home/kde-connect.nix
      ../../modules/home/kitty.nix
      ../../modules/home/languages.nix
      ../../modules/home/media.nix
      ../../modules/home/nextcloud.nix
      ../../modules/home/niri.nix
      ../../modules/home/noctalia.nix
      ../../modules/home/ocaml.nix
    ];
  };

  networking.hostName = "carbonara";

  sops.secrets."system/user/redgl0w-hash" = {
    sopsFile = ./secrets.yml;
    neededForUsers = true;
  };

  users.users.redgl0w = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [];
    hashedPasswordFile = config.sops.secrets."system/user/redgl0w-hash".path;
    shell = pkgs.nushell;
  };

  environment.systemPackages = with pkgs; [ git ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  
  system.stateVersion = "25.11";
}

