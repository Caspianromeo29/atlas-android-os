# Development roadmap

Atlas OS welcomes developers who want to help bring the Android 16 integration
from source to a reproducible build. Milestones are tracked by evidence rather
than speculative release dates.

## Available foundation

- [x] Hardware-neutral product configuration and separate build targets.
- [x] Source staging, build helpers and repository consistency checks.
- [x] Architecture, build and contribution documentation.

## Next milestones — contributions welcome

- [ ] Resolve Android 16 product inheritance against the reference AOSP checkout.
- [ ] Complete AOSP configuration validation (`m nothing`).
- [ ] Produce `system.img` with recorded checksums.
- [ ] Establish repeatable Cuttlefish boot tests.
- [ ] Develop per-device GSI validation criteria.
- [ ] Introduce original system improvements on a reproducible foundation.
- [ ] Define release signing, versioning and security update policy.

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to share progress and
[STATUS.md](STATUS.md) for the current evidence record.
