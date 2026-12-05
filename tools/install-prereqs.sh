#!/usr/bin/env bash
# Print suggested Ubuntu setup commands; never install anything automatically.
set -euo pipefail
cat <<'EOF'
Reference Ubuntu x86-64 development host:
sudo apt-get update
sudo apt-get install -y git-core gnupg flex bison build-essential zip curl zlib1g-dev libc6-dev-i386 lib32z1-dev x11proto-core-dev libx11-dev lib32readline-dev lib32ncurses-dev libgl1-mesa-dev libxml2-utils xsltproc unzip fontconfig python3 rsync xz-utils openjdk-17-jdk
Install the Android repo launcher following https://source.android.com/docs/setup/download
Check release-specific prerequisites at https://source.android.com/docs/setup/start/requirements
For ARM64 hosts, do not use the x86 multilib list blindly; verify native host tools and distro dependencies.
EOF
