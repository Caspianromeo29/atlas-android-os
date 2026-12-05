# Contributing to Atlas OS

Developers interested in AOSP, Android build engineering, Project Treble,
virtual devices or system security are welcome. A reproducible failure report
is just as valuable as a successful build.

## Good places to start

- Run `python3 tests/static/check.py`.
- Validate product inheritance with the reference AOSP checkout.
- Attempt the GSI or Cuttlefish build using [the build guide](docs/BUILD.md).
- Investigate a specific build error or improve documentation.
- Contribute an integration fix or a recorded virtual boot result.

## Reporting results

Open an issue with the Atlas commit, exact AOSP revision, host architecture,
target, command, expected behavior, observed behavior and sanitized logs.
Include image hashes where available. Clearly distinguish tests actually run
from proposed behavior.

## Pull requests

Keep changes focused and include their purpose, security impact and validation
results. For AOSP configuration changes, attach `m nothing` output or state
which checks still need to be run. Preserve upstream license notices.
Do not submit proprietary firmware, private signing keys or credentials.

Review is based on technical merit, provenance, and available evidence.

Use the [build report issue template](.github/ISSUE_TEMPLATE/build_report.md), or choose Build report when creating an issue. It covers the exact revisions, host, target, commands, first causal error, and sanitized evidence.
