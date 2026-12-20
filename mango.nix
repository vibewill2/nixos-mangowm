{ inputs, ... }:
{
  imports = [
    inputs.mango.hmModules.mango
  ];

  wayland.windowManager.mango = {
    enable = true;

    # Inicia o Noctalia Shell junto com a sessão (equivale a exec_once=noctalia)
    autostart_sh = ''
      noctalia &
    '';

    settings = {
      # ==========================================
      # APARENCIA
      # ==========================================
      blur = 1;
      border_radius = 8;
      no_radius_when_single = 0;

      # Descomente se quiser voltar a usar bordas, gaps ou cores Catppuccin Mocha:
      # borderpx = 2;
      # gappih = 8;
      # gappiv = 8;
      # gappoh = 12;
      # gappov = 12;
      # rootcolor = "0x181825ff";
      # bordercolor = "0x45475aff";
      # focuscolor = "0x89b4faff";

      # Blur e transparencia para Nautilus (40% transparente = 60% opaco)
      window_rule = [
        "focused_opacity:0.6,unfocused_opacity:0.6,app_id:org.gnome.Nautilus"
      ];

      # ==========================================
      # COMPORTAMENTO
      # ==========================================
      xkb_rules_layout = "br";
      # sloppyfocus = 1;
      # warpcursor = 1;
      # focus_on_activate = 1;
      # numlockon = 1;

      # ==========================================
      # ATALHOS
      # ==========================================
      bind = [
        # Terminal
        "SUPER,Return,spawn,kitty"

        # Recarregar configuracao
        "SUPER,r,reload_config"

        # Noctalia
        "SUPER,space,spawn,noctalia msg panel-toggle launcher"
        "SUPER,O,toggleoverview"
        "SUPER,Y,spawn,noctalia msg panel-toggle ishan0121/wallpaper-deck:picker"
        "SUPER,C,spawn,noctalia-shell ipc call controlCenter toggle"
        "SUPER,N,switch_layout"
        "SUPER,COMMA,spawn,noctalia-shell ipc call settings toggle"

        # Janelas
        "SUPER,Q,killclient"
        "SUPER,F,togglefullscreen"

        # Foco
        "SUPER,Left,focusdir,left"
        "SUPER,Right,focusdir,right"
        "SUPER,Up,focusdir,up"
        "SUPER,Down,focusdir,down"

        # Trocar posicao das janelas
        "SUPER+SHIFT,Left,exchange_client,left"
        "SUPER+SHIFT,Right,exchange_client,right"
        "SUPER+SHIFT,Up,exchange_client,up"
        "SUPER+SHIFT,Down,exchange_client,down"

        # Workspaces
        "SUPER,1,view,1"
        "SUPER,2,view,2"
        "SUPER,3,view,3"
        "SUPER,4,view,4"
        "SUPER,5,view,5"
        "SUPER,6,view,6"
        "SUPER,7,view,7"
        "SUPER,8,view,8"
        "SUPER,9,view,9"

        # Enviar janela para workspace
        "SUPER+SHIFT,1,tag,1"
        "SUPER+SHIFT,2,tag,2"
        "SUPER+SHIFT,3,tag,3"
        "SUPER+SHIFT,4,tag,4"
        "SUPER+SHIFT,5,tag,5"
        "SUPER+SHIFT,6,tag,6"
        "SUPER+SHIFT,7,tag,7"
        "SUPER+SHIFT,8,tag,8"
        "SUPER+SHIFT,9,tag,9"

        # Layouts
        "SUPER,S,setlayout,scroller"
        "SUPER,T,setlayout,tile"
        "SUPER,M,setlayout,monocle"
        "SUPER,G,setlayout,grid"

        # Aplicativos
        "SUPER,W,spawn,google-chrome"

        # Multimidia
        "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"
        "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        "NONE,XF86MonBrightnessUp,spawn,brightnessctl set +5%"
        "NONE,XF86MonBrightnessDown,spawn,brightnessctl set 5%-"

        # Captura de tela
        ''SUPER,PRINT,spawn_shell,grim -g "$(slurp)" - | wl-copy''

        # Sair
        "SUPER+SHIFT,E,quit"
      ];
    };

    # Mantem a inclusao do arquivo de cores/tema gerado pelo Noctalia
    extraConfig = ''
      source=~/.config/mango/noctalia.conf
    '';
  };
}

