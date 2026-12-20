
# NixOS - MangoWM + Noctalia Shell

{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # ==========================================
  # FLAKES
  # ==========================================

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # ==========================================
  # BOOT
  # ==========================================

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ==========================================
  # REDE
  # ==========================================

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  
  # COMANDO NH
  
    programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/etc/nixos";
    };
  
  # PENDRIVER ==============================
  
  services.udisks2.enable = true;
  services.gvfs.enable = true;
 

  # ==========================================
  # IDIOMA E HORARIO
  # ==========================================

  time.timeZone = "America/Sao_Paulo";

  i18n.defaultLocale = "pt_BR.UTF-8";

  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  console.keyMap = "br-abnt2";

  # ==========================================
  # MANGOWM
  # ==========================================

  programs.mango = {
    enable = true;
    addLoginEntry = true;
  };

  # ==========================================
  # NOCTALIA SHELL
  # ==========================================

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  # ==========================================
  # GERENCIADOR DE LOGIN
  # ==========================================

  services.displayManager.noctalia-greeter = {
  enable = true;
  } ;

  # ==========================================
  # IMPRESSAO
  # ==========================================

  services.printing.enable = true;
  
  # Gera os arquivos base em /etc/containers (incluindo policy.json)
  virtualisation.containers.enable = true;

  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # Cria o alias `docker` apontando para `podman`
    defaultNetwork.settings.dns_enabled = true; # Permite resolução DNS entre contêineres
  };


  # ==========================================
  # AUDIO - PIPEWIRE
  # ==========================================

  services.pulseaudio.enable = false;

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ==========================================
  # USUARIO
  # ==========================================

  users.users.vibewill = {
    isNormalUser = true;
    description = "vibewill";

    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd"
    ];
  }; 

  # ==========================================
  # VIRT-MANAGER
  #===========================================
 
  programs.virt-manager.enable = true;

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      vhostUserPackages = with pkgs; [ virtiofsd ]; # pastas compartilhadas (virtiofs)
    };
  };
  

  # ==========================================
  # APLICATIVOS
  # ==========================================

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
   
    
  ];

  # ==========================================
  # PACOTES PROPRIETARIOS
  # ==========================================

  nixpkgs.config.allowUnfree = true;

  # ==========================================
  # FIRMWARE
  # ==========================================

  hardware.enableRedistributableFirmware = true;

  # ==========================================
  # VERSAO DO NIXOS
  # ==========================================

  system.stateVersion = "26.11";
}

