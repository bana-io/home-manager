# `LINUX`

<!-- install -D <(printf '%s\n' "
experimental-features = nix-command flakes
max-jobs = 8
cores = 4
") ~/.config/nix/nix.conf -->

Commands to run before/after setting Home Manager.

## `grub` / `grubby` Configuration on Fedora

```sh
sudo grubby --update-kernel=/boot/vmlinuz-7.3.6-300.hdmi21_dev_144Hz.fc45.x86_64 --args='nosplash sysrq_always_enabled=1 i915.enable_psr=0 xe.enable_psr=0 i915.enable_fbc=0 intel_idle.max_cstate=1'
```

## Get and Configure

```sh
# Setup `sudoers`
echo 'Defaults    secure_path = /home/ubuntu/.nix-profile/bin:/home/mbana/.nix-profile/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/var/lib/snapd/snap/bin' | sudo tee /etc/sudoers.d/nix-path
echo -e "$(whoami) ALL=(ALL) NOPASSWD:ALL\n" | sudo tee -a /etc/sudoers.d/99-$(whoami)
echo -e "mbana ALL=(ALL) NOPASSWD:ALL\n" | sudo tee -a /etc/sudoers.d/99-mbana
```

```sh
# Allow running `dmesg` as normal user, i.e., not root.
echo 'kernel.dmesg_restrict = 0' | sudo tee -a /etc/sysctl.d/999-kernel.conf
echo 'kernel.sysrq = 1' | sudo tee -a /etc/sysctl.d/999-kernel.conf
# For VSCode.
echo 'fs.inotify.max_user_watches = 524288' | sudo tee -a /etc/sysctl.d/999-fs.conf
# Refresh settings
sudo sysctl --system
# Setup the `groups` and add user to the group.
echo kvm libvirt wireshark docker dialout | xargs -n 1 sudo groupadd || echo 'group already exists'
sudo usermod --append --groups kvm,libvirt,wireshark,docker,dialout "$(whoami)"
# # Wireshark
# sudo cp $(readlink -f ~/.nix-profile/bin/dumpcap) ~/.local/bin/dumpcap
# sudo chown root:wireshark ~/.local/bin/dumpcap
# sudo chmod 750 ~/.local/bin/dumpcap
# sudo setcap cap_net_raw,cap_net_admin=ep ~/.local/bin/dumpcap
# # sudo setcap cap_net_raw,cap_net_admin+eip ~/.local/bin/dumpcap
```

IPv4 and IPv6 forwarding:

```sh
# Create a drop-in configuration file
sudo tee /etc/sysctl.d/999-ip-forward.conf <<'EOF'
# Enable IPv4 packet forwarding
net.ipv4.ip_forward = 1
# Enable IPv6 packet forwarding
net.ipv6.conf.all.forwarding = 1
# Also enable for the default interface template
net.ipv6.conf.default.forwarding = 1
EOF
```

If you want to disable IPv6:

```sh
# Disable IPv6
echo 'net.ipv6.conf.all.disable_ipv6 = 1' | sudo tee -a /etc/sysctl.d/999-ipv6.conf
echo 'net.ipv6.conf.default.disable_ipv6 = 1' | sudo tee -a /etc/sysctl.d/999-ipv6.conf
echo 'net.ipv6.conf.lo.disable_ipv6 = 1' | sudo tee -a /etc/sysctl.d/999-ipv6.conf
```

## Post Install / Quality of Life on Ubuntu

```sh
# Remove/Disable unattended upgrades.
sudo systemctl disable --now unattended-upgrades
sudo apt remove -y unattended-upgrades

# Remove/Disable Ubuntu SystemD Daily.Timers, see https://gist.github.com/posilva/1cefb5bf1eeccf9382920e5d57a4b3fe.

sudo systemctl kill --kill-who=all apt-daily.service
sudo systemctl kill --kill-who=all apt-daily-upgrade.service

sudo systemctl stop apt-daily.timer
sudo systemctl disable apt-daily.timer
sudo systemctl stop apt-daily.service
sudo systemctl disable apt-daily.service

sudo systemctl stop apt-daily-upgrade.timer
sudo systemctl disable apt-daily-upgrade.timer
sudo systemctl stop apt-daily-upgrade.service
sudo systemctl disable apt-daily-upgrade.service
sudo systemctl daemon-reload
sudo systemctl reset-failed

sudo rm -v /etc/systemd/system/timers.target.wants/apt-daily.timer
sudo rm -v /etc/systemd/system/timers.target.wants/apt-daily-upgrade.timer

sudo mv -v /usr/lib/apt/apt.systemd.daily /usr/lib/apt/apt.systemd.daily.DISABLED
sudo mv -v /lib/systemd/system/apt-daily.service /lib/systemd/system/apt-daily.service.DISABLED
sudo mv -v /lib/systemd/system/apt-daily.timer /lib/systemd/system/apt-daily.timer.DISABLED
sudo mv -v /lib/systemd/system/apt-daily-upgrade.service /lib/systemd/system/apt-daily-upgrade.service.DISABLED
sudo mv -v /lib/systemd/system/apt-daily-upgrade.timer /lib/systemd/system/apt-daily-upgrade.timer.DISABLED

# Remove snap/snapd
sudo apt remove --purge snapd gnome-software-plugin-snap
sudo rm -rfv /var/cache/snapd/
rm -frv ~/snap
# sudo apt-mark hold snapd
```

## Developers

```sh
sudo apt install debuginfod gdb llvm lldb
echo 'kernel.randomize_va_space = 0' | sudo tee -a /etc/sysctl.d/999-kernel.conf
echo 'unqualified-search-registries = ["docker.io"]' | sudo tee -a /etc/containers/registries.conf.d/10-unqualified-search-registries.conf
```

## Notes

* For commands that require `sudo` run `sudo $(which bpftop)` as `--preserve-env` is not supported by `sudo-rs` at the moment, which Ubuntu will soon switch to, see: <https://github.com/trifectatechfoundation/sudo-rs/issues/1299> for more information.
