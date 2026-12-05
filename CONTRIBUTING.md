# Contributing

Thanks for considering contributions to Atlas OS.

1. Open a focused issue describing the bug, platform revision, exact command,
   expected behavior, observed behavior, and relevant logs (with secrets removed).
2. Make changes on a branch and keep each pull request focused.
3. Run `python3 tests/static/check.py`; optionally run `bash -n tools/*.sh`.
4. When changing an AOSP product configuration, provide output from `m nothing`
   against the documented base tag, or explicitly state that the change is untested.
5. Do not fabricate performance numbers, build success, compatibility claims, or logs.
6. Do not submit proprietary firmware, private signing keys, or code you cannot license.

Pull requests may be merged only after maintainers review scope, provenance,
security impact, and the available verification evidence.
