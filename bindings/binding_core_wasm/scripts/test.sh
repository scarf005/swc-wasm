#!/usr/bin/env bash

set -eu

wasm-pack build --out-name wasm --release --scope=swc --target nodejs --features plugin
cargo build --manifest-path ../../crates/swc_plugin_backend_tests/tests/fixture/swc_noop_plugin/Cargo.toml --release --target=wasm32-wasip1
npx --yes --package @rstest/core@0.7.8 rstest "$@"
