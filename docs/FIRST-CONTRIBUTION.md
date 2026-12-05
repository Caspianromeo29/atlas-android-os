# First contribution guide

Atlas OS needs its first recorded Android build. Start with an issue from the
[engineering backlog](https://github.com/Caspianromeo29/atlas-android-os/issues).
You do not need a build server for documentation, static tooling, or upstream
source-path research.

## How to choose a task

- New contributors: improve error messages, docs or test coverage.
- AOSP developers: verify product inheritance and lunch targets.
- Build-host operators: capture the first graph or image build log.
- Virtualization developers: establish repeatable Cuttlefish boot evidence.

Before opening a PR, run both local tests:

```bash
python3 tests/static/check.py
python3 tests/static/test_build_shell.py
```

The mock test checks shell behavior only. It is not Android build evidence.
Use a dedicated Linux test host, with no physical Android devices attached,
for Cuttlefish validation. The VM test uses an explicit loopback ADB endpoint
(default 127.0.0.1:6520); adjust ATLAS_CF_ADB_SERIAL for your known local VM
if necessary.

Share the exact source revisions, logs and observed results, including failures.
