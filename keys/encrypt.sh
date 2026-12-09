#!/usr/bin/env bash
set -x

export AGE_PASSPHRASE

cd "$HOME/.ssh" || exit 1
find . -maxdepth 1 -name 'id*' -a ! -name '*.pub' -exec \
	age --encrypt -j batchpass --armor --output "${HOME}/.config/home-manager/dotfiles/.ssh/{}.age" "{}" \;
