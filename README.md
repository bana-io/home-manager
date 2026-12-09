# `home-manager`

Nix Home Manager configuration, see <https://nix-community.github.io/home-manager>.

## Install Nix

### Ubuntu

```sh
sudo apt update -y && sudo apt install -y curl git dconf-service zsh
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
# Restart shell, reboot, logout an log back in or start a new shell.
exit
```

### Fedora

```sh
sudo dnf reinstall -y nix nix-daemon zsh git
sudo systemctl enable --now nix-daemon.service
sudo systemctl start --now nix-daemon.service
# Restart shell, reboot, logout an log back in or start a new shell.
```

## Install and/or Configure `home-manager`

```sh
install -D <(printf '%s\n' "experimental-features = nix-command flakes") ~/.config/nix/nix.conf
echo "trusted-users = root @wheel" | sudo tee -a /etc/nix/nix.conf
sudo systemctl restart nix-daemon.service
git clone https://github.com/bana-io/home-manager.git ~/.config/home-manager
# Remove `HM_SKIP_FONTS=1` if you are installing in a desktop environment.
HM_SKIP_FONTS=1 nix run home-manager/master -- init --switch
sudo chsh --shell /usr/bin/zsh $(whoami)
```

Then start a new shell or optionally just reboot.

## Rust

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- --no-modify-path -y
echo '. "${HOME}/.cargo/env"' | tee -a ~/.zprofile
```

## History

Replace `ATUIN_KEY` below with an actual valid key, and the reason we install latest `atuin` is because the Nix package trials the official one by at least 3 months:

```sh
atuin login --username 'mbana' --key="${ATUIN_KEY}"
atuin sync
```
