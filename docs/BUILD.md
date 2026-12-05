# Build guide

Use a dedicated Linux AOSP build host with the Android repo tool, Git, Python, rsync, sufficient disk and RAM. Follow the upstream [AOSP setup guide](https://source.android.com/docs/setup/start).

Run `tools/bootstrap.sh gsi` for ARM64 or `tools/bootstrap.sh cf` for a host-matched virtual target. Use `all` for both. Logs and image hashes are stored in the AOSP checkout under `atlas-evidence/`. Build success does not establish boot compatibility.
