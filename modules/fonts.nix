_:
{
  fonts.fontconfig = {
    enable = true;
    antialiasing = true;
    hinting = "slight";
    subpixelRendering = "rgb";
    defaultFonts = {
      monospace = [ "Iosevka" ];
      emoji = [ "Noto Color Emoji" ];
      # serif = [ "Libertinus Serif" ];
      # sansSerif = [ "Hanken Grotesk" ];
    };
  };
}
