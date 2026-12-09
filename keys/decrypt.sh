#!/usr/bin/env bash
export AGE_PASSPHRASE

cd ~/.ssh
ls --ignore=*.pub -1 id* | xargs -I{} age --decrypt --passphrase --armor --output ~/.config/home-manager/dotfiles/.ssh/{} {}
