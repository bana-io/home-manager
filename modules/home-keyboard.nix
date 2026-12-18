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
    model = "pc105";
    options = [
      "terminate:ctrl_alt_bksp"
    ];
  };
}
