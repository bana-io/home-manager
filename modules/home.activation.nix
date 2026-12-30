{
  lib,
  ...
}:
{
  # home.activation = {
  #   setupSystem = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
  #     # Allow running `sudo` without password for the current user.
  #     printf "%s\n" "$(whoami) ALL=(ALL) NOPASSWD:ALL" | /usr/bin/sudo tee /etc/sudoers.d/999-$(whoami) 1>/dev/null
  #     printf "%s\n" 'ubuntu ALL=(ALL) NOPASSWD:ALL'  | /usr/bin/sudo tee /etc/sudoers.d/999-ubuntu 1>/dev/null
  #     printf "%s\n" 'mbana ALL=(ALL) NOPASSWD:ALL' | /usr/bin/sudo tee /etc/sudoers.d/999-mbana 1>/dev/null

  #     /usr/bin/sudo tee /etc/sysctl.d/999-kernel.conf <<'EOF' 1>/dev/null
  #     # Allow running `dmesg` as normal user, i.e., not root.
  #     kernel.dmesg_restrict = 0
  #     kernel.sysrq = 1
  #     kernel.randomize_va_space = 0
  #     EOF

  #     /usr/bin/sudo tee /etc/sysctl.d/999-fs.conf <<'EOF' 1>/dev/null
  #     # For VSCode.
  #     fs.inotify.max_user_watches = 524288
  #     EOF

  #     /usr/bin/sudo tee /etc/sysctl.d/999-net.conf <<'EOF' 1>/dev/null
  #     # Enable IPv4 packet forwarding
  #     net.ipv4.ip_forward = 1
  #     # Enable IPv6 packet forwarding
  #     net.ipv6.conf.all.forwarding = 1
  #     ## Also enable for the default interface template
  #     #net.ipv6.conf.default.forwarding = 1
  #     EOF

  #     # Refresh settings
  #     /usr/bin/sudo sysctl --system 1>/dev/null

  #     # Setup the `groups` and add user to the groups.
  #     printf '%s\n' render video kvm libvirt wireshark docker dialout | xargs -I{} /usr/bin/sudo sh -c 'groupadd {} 2>&1 | grep -v "already exists" || true'
  #     /usr/bin/sudo usermod --append --groups render,video,kvm,libvirt,wireshark,docker,dialout "$(whoami)"

  #     # Ensure subordinate UID/GID ranges exist for rootless Podman.
  #     if ! grep -q "^$(whoami):" /etc/subuid 2>/dev/null; then
  #       /usr/bin/sudo usermod --add-subuids 100000-165535 "$(whoami)"
  #     fi
  #     if ! grep -q "^$(whoami):" /etc/subgid 2>/dev/null; then
  #       /usr/bin/sudo usermod --add-subgids 100000-165535 "$(whoami)"
  #     fi

  #     # Setup secure path for sudoers.
  #     echo 'Defaults    secure_path="/home/ubuntu/.nix-profile/bin:/home/mbana/.nix-profile/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/var/lib/snapd/snap/bin"' | /usr/bin/sudo tee /etc/sudoers.d/nix-path 1>/dev/null
  #     /usr/bin/sudo visudo -cf /etc/sudoers.d/nix-path 1>/dev/null
  #   '';
  # };
}
