# `home-manager`

Nix Home Manager configuration, see <https://nix-community.github.io/home-manager>.

## Install Nix

### Ubuntu

```sh
sudo apt update -y
sudo apt install -y curl git zsh dconf-service 
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
exec bash
```

### Fedora

See detailed user guide at <https://computingforgeeks.com/nix-package-manager-fedora/>:

```sh
sudo dnf update -y
sudo dnf install -y curl git zsh nix nix-daemon
sudo systemctl enable --now nix-daemon.service
exec bash
```

## Install and Configure `home-manager`

```sh
git clone https://github.com/bana-io/home-manager.git ~/.config/home-manager
# `export IS_HEADLESS=1` # If you are installing in on a headless server, add this variable.
nix --extra-experimental-features "nix-command flakes pipe-operators" run home-manager/release-26.11 -- switch --impure --extra-experimental-features "nix-command flakes pipe-operators"
sudo systemctl restart --now nix-daemon.service
sudo chsh --shell /usr/bin/zsh $(whoami)
exec zsh
```

## Modifications

Upon modifying `~/.config/home-manager/*` execute the command below:

```sh
home-manager switch --impure
# Or if that fails, try the below:
home-manager --extra-experimental-features "nix-command flakes pipe-operators" switch --impure
```
