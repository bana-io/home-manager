# `ZSH-SUDO-DEBUG`

```sh
zstyle ':completion:*:sudo:*' command-path \
  /home/$USER/.nix-profile/bin \
  /nix/var/nix/profiles/default/bin \
  /usr/local/sbin \
  /usr/local/bin \
  /usr/sbin \
  /usr/bin \
  /sbin \
  /bin

zstyle ':completion:*:sudo:*' environ \
  PATH="$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
```
