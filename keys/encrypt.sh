#!/usr/bin/env bash
set -x

cd "$HOME/.ssh" || exit 1
find . -maxdepth 1 -name 'id*' -a ! -name '*.pub' -exec \
  age --encrypt -j batchpass --armor --output "${HOME}/.config/home-manager/dotfiles/.ssh/{}.age" "{}" \;

export AGE_PASSPHRASE='<PASSWORD>'
age --encrypt --armor -j batchpass --output id_ed25519.age ~/.ssh/id_ed25519
