#!/usr/bin/env bash
# Prints the client specification version supported by the unleash-yggdrasil
# crate that yggdrasilffi resolves to, read from the file that crate ships.
set -euo pipefail

cd "$(dirname "$0")/.."

spec_file=$(cargo metadata --format-version 1 --manifest-path yggdrasilffi/Cargo.toml |
    jq -r '.packages[] | select(.name == "unleash-yggdrasil") | .manifest_path | sub("Cargo\\.toml$"; "client-specification-version")')

cat "$spec_file"
