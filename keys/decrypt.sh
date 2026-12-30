#!/usr/bin/env bash
set -x

cd "$HOME/.ssh" || exit
# ls --ignore=*.pub -1 id* | xargs -I{} age --decrypt --passphrase --armor --output ~/.config/home-manager/dotfiles/.ssh/{} {}

export AGE_PASSPHRASE='<PASSWORD>'
age --decrypt -j batchpass ./id_ed25519.age
