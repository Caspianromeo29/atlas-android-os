# Build-agent handoff

**Baseline:** AOSP tag `android-16.0.0_r4` (upstream product paths still to be verified).
**Repository state:** Standalone source overlay, prepared for Git; no AOSP compilation
or boot test has been performed.

## Instructions

1. Read README.md, STATUS.md, docs/BUILD.md and docs/ARCHITECTURE.md.
2. Run `python3 tests/static/check.py` and preserve its output.
3. On a sufficiently provisioned Linux host, run `./tools/bootstrap.sh --target gsi`.
4. Resolve failures using the first causal error from the build log; do not disable checks.
5. On an appropriate KVM host, build the virtual target and attempt a real boot.
6. Preserve exact commits, commands, logs, image hashes, and binary provenance.
7. Do not claim compatibility or successful builds without concrete evidence.
8. Never unlock, flash, erase or modify a physical device as part of automation.
