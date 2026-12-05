# Development and validation

**Developer Preview — source distribution**

The product definitions, build tooling and offline checks are available for
developer evaluation. No Android compilation or boot result has been recorded,
and there is no installable release at this stage.

## Validation milestones

| Milestone | Progress | Evidence to submit |
| --- | --- | --- |
| Source layout and product definitions | Available | Repository tree |
| Repository consistency checks | Available to run | CI or local output |
| AOSP product integration | Ready for developer validation | `lunch` and `m nothing` output |
| Image compilation | Awaiting first recorded build | Build log and image SHA-256 |
| Cuttlefish boot testing | Awaiting first recorded boot | VM logs and `adb` output |
| Physical compatibility | Open for authorized device research | Device-specific report |

## Share a result

Include the Atlas commit, AOSP manifest revision, host architecture, target,
commands, outcome and relevant sanitized logs. For an image build, include its
hash. For boot testing, identify the exact image and target.

Both successful runs and reproducible failures help establish the platform's
actual capabilities. Update verification records only with dated evidence.
Virtual boot evidence does not establish physical-device compatibility.
