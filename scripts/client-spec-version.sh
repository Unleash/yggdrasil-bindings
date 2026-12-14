#!/usr/bin/env bash
# Prints the client specification version supported by the unleash-yggdrasil
# crate that a manifest resolves to, read from the file that crate ships.
set -euo pipefail

cd "$(dirname "$0")/.."

manifest=${1:-yggdrasilffi/Cargo.toml}

spec_file=$(cargo metadata --format-version 1 --manifest-path "$manifest" |
    jq -j '.packages[] | select(.name == "unleash-yggdrasil") | .manifest_path | sub("Cargo\\.toml$"; "client-specification-version")')

cat "$spec_file"
