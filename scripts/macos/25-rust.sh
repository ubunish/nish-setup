#!/usr/bin/env bash
# Rust toolchain via rustup (official installer, not Homebrew).
# rustup reads a repo's rust-toolchain.toml and fetches the pinned toolchain on
# first build, which Homebrew's rust formula cannot do. Builds zenohd from source.
set -euo pipefail
source "$(dirname "$0")/../lib.sh"
require_macos

CARGO_BIN="$HOME/.cargo/bin"

has_rustup() { has_cmd rustup || [[ -x "$CARGO_BIN/rustup" ]]; }

do_check() {
  if has_rustup; then
    ok "rustup installed ($("$CARGO_BIN/rustup" --version 2>/dev/null | head -1))"
  else
    warn "rustup not installed"
  fi
  return 0
}

do_install() {
  if has_rustup; then
    ok "rustup already installed"
    return 0
  fi
  log "Installing rustup + stable toolchain"
  # The installer adds `. "$HOME/.cargo/env"` to ~/.zshenv and ~/.profile.
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  ok "rustup installed — open a new shell, or: source \"\$HOME/.cargo/env\""
}

do_uninstall() {
  if ! has_rustup; then
    skip "rustup not installed"
    return 0
  fi
  # Removes ~/.cargo and ~/.rustup: every toolchain and every `cargo install` binary.
  if confirm "Remove rustup, all toolchains and cargo-installed binaries?"; then
    "$CARGO_BIN/rustup" self uninstall -y
    ok "rustup removed"
  else
    warn "rustup left in place"
  fi
}

dispatch "$@"
