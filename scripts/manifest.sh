#!/usr/bin/env bash
# Central manifest: the single source of truth for what nish-setup installs.
# Data only — no logic. Sourced by lib.sh, so every step sees these arrays.
#
# Step registry entries are "id|file|default" strings:
#   id      stable handle used by --skip / --only / --list
#   file    script under scripts/<os>/
#   default on | off — whether the step runs in a plain ./setup.sh
#
# Indexed arrays of pipe-delimited strings (not associative arrays) keep this
# portable to the macOS system bash 3.2.

# --- Step registries -------------------------------------------------------

MACOS_STEPS=(
  "homebrew|00-homebrew.sh|on"
  "cli-tools|10-cli-tools.sh|on"
  "claude-code|20-claude-code.sh|on"
  "rust|25-rust.sh|on"
  "apps|30-apps.sh|on"
  "foxglove-extensions|35-foxglove-extensions.sh|on"
  "accounts|40-accounts.sh|on"
  "tailscale|45-tailscale.sh|on"
  "signin|50-signin.sh|on"
  "ssh-key|60-ssh-key.sh|on"
  "python-envs|70-python-envs.sh|on"
  "huggingface|80-huggingface.sh|on"
)

UBUNTU_STEPS=(
  "system-update|00-system-update.sh|on"
  "base-deps|10-base-deps.sh|on"
  "cli-tools|20-cli-tools.sh|on"
  "nvidia|30-nvidia.sh|on"
  "tailscale|40-tailscale.sh|on"
  "apps|50-apps.sh|on"
  "signin|60-signin.sh|on"
  "ssh-server|65-ssh-server.sh|on"
  "sudo-nopasswd|75-sudo-nopasswd.sh|on"
  "ros2|80-ros2.sh|on"
  "python-envs|82-python-envs.sh|on"
  "huggingface|86-huggingface.sh|on"
  "isaac-sim|88-isaac-sim.sh|on"
)

# --- Package arrays --------------------------------------------------------

# xcodegen generates the fm-desktop iOS companion's Xcode project from its
# project.yml. Xcode itself is absent on purpose: Homebrew cannot install it
# (App Store only), so it stays a manual step — see docs/macos.md.
# arduino-cli builds the Pico firmware for the FM-TG1 gripper tactile glove
# (fm-tactile/gripper-glove/firmware).
MACOS_FORMULAE=(gh uv python node cloudflare-wrangler jq mermaid-cli starship xcodegen rclone awscli arduino-cli)

MACOS_CASKS=(
  slack
  claude
  visual-studio-code
  google-drive
  foxglove-studio
  spotify
  vorssaint
  orbstack
  # 1Password 8. Its Safari extension ships inside the app — the standalone
  # "1Password for Safari" is the version 7 companion and has no cask. Enabling
  # the extension is a Safari setting; see docs/macos.md.
  1password
  # The `op` binary. Homebrew ships it as a cask, not a formula. Lets a script
  # read a secret at run time (`op run -- ./deploy.sh`) instead of keeping a
  # token in a dotfile.
  1password-cli
  # KiCad opens and exports the glove's boards; FreeCAD opens its STEP parts
  # (fm-tactile/gripper-glove/electronics, mechanical).
  kicad
  freecad
  # JLCONE: JLCPCB desktop client for quoting, ordering and order tracking.
  jlcone
  # Search: small WebKit browser (github.com/driceroland/Search). Lives in its
  # own tap, so the full name is listed; `brew install` taps it on first use.
  driceroland/tap/search
)

# Foxglove Studio extensions built from source by 35-foxglove-extensions.sh.
# Entry format: name|repo_url|install_glob[|subdir]
#   install_glob is relative to ~/.foxglove-studio/extensions.
#   subdir (optional) is the path within the repo holding the extension's
#   package.json, for repos where the extension is not at the root.
# Cloned at default-branch HEAD (tracks main) — no upstream tags to pin yet.
MACOS_FOXGLOVE_EXTENSIONS=(
  "joint-state-publisher|https://github.com/rogy-ken/foxglove-joint-state-publisher|rogyken.joint-state-publisher-*"
  "fm-teleop|https://github.com/first-motive/fm-ros2|firstmotive.fm-teleop-*|fm_teleop/fm_teleop_panel"
)

# Base apt deps installed early on Ubuntu. jq mirrors the macOS formula.
UBUNTU_APT=(
  curl
  git
  openssh-server
  ca-certificates
  gnupg
  lsb-release
  software-properties-common
  jq
)

# ROS 2 Humble package set.
UBUNTU_ROS_APT=(
  ros-humble-desktop
  ros-humble-ros2-control
  ros-humble-ros2-controllers
  ros-humble-moveit
  ros-humble-rqt-joint-trajectory-controller
  ros-humble-moveit-servo
  ros-humble-foxglove-bridge
  python3-rosdep
  python3-colcon-common-extensions
  python3-vcstool
)
