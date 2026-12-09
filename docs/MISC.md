# `MISC`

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
