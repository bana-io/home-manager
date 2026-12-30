{
  ...
}:
{
  home.keyboard = {
    enable = true;
    layout = "gb";
    # $ localectl list-x11-keymap-variants gb
    # variant = "intl";
    # variant = "extd";
    # variant = "";
    model = "pc105";
    options = [
      "custom:rwin_menu"
      "terminate:ctrl_alt_bksp"
    ];
  };
}
