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

See detailed user guide at <https://computingforgeeks.com/nix-package-manager-fedora/>:

```sh
sudo dnf update -y && sudo dnf install -y nix nix-daemon zsh git
sudo systemctl enable --now nix-daemon.service
sudo systemctl restart --now nix-daemon.service
# Restart shell, reboot, logout an log back in or start a new shell.
```

## Install and Configure `home-manager`

```sh
install -D <(printf '%s\n' "experimental-features = nix-command flakes") ~/.config/nix/nix.conf
echo "trusted-users = root @wheel" | sudo tee -a /etc/nix/nix.conf
sudo systemctl restart --now nix-daemon.service
git clone https://github.com/bana-io/home-manager.git ~/.config/home-manager
# Remove `HM_SKIP_FONTS=1` if you are installing in a desktop environment.
HM_SKIP_FONTS=1 nix run home-manager/master -- switch --flake .
sudo chsh --shell /usr/bin/zsh $(whoami)
```

Then start a new shell or optionally just reboot.
