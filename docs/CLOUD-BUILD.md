# Cloud and dedicated-runner builds

The Android 16 source build workflow is manual and owner-only on main. It does
not provision a server, run on pull requests, or start on ordinary pushes.
A compatible runner must be supplied before dispatch.

## Runner requirements

- x86-64 Linux, preferably Ubuntu 24.04.
- 16 vCPUs, 64 GB RAM and 500–600 GB SSD recommended for a fresh checkout.
- At least 400 GB free in the build directory (preflight enforces this) and
  at least 32 GB RAM (project policy; 64 GB recommended).
- Install AOSP host dependencies and the Android repo launcher using
  [official setup instructions](https://source.android.com/docs/setup/start/requirements).
  Ensure Git identity is configured for non-interactive repo init.
- KVM is not necessary for this compilation workflow.

## Connect infrastructure

For a dedicated self-hosted server, open repository Settings → Actions → Runners →
New self-hosted runner. Follow GitHub's Linux x64 instructions and assign the
custom label **atlas-aosp**. Use a dedicated, non-root account and an isolated
server. Do not expose personal data or unrelated credentials to the runner.

Alternatively use an eligible GitHub larger Linux runner with the required
resources. Set repository Actions variable ATLAS_RUNNER_LABEL to its unique
runner label. Check plan eligibility and billing before dispatch. Standard
hosted runners are not sufficient.

Set ATLAS_BUILD_ROOT to an absolute path on the large disk if the runner's
temporary directory is on a small filesystem. The runner user must have write
access. This workflow uses a fresh uniquely named directory per attempt and
does not automatically delete any source or build output. Reclaim space manually
on a self-hosted server after preserving evidence. Do not use a personal machine
as a runner for untrusted code; keep the dedicated build workflow owner-only.

## Run the first build

1. Open Actions → Android 16 source build → Run workflow on main.
2. Choose target gsi and stage graph. Leave upload_image off. This checks the
   actual AOSP configuration without compiling a full image.
3. Review the evidence artifact. Resolve any product configuration errors.
4. Run target gsi, stage image after graph validation. Select upload_image
   only if you want GitHub to store the resulting system.img.
5. Download logs, the resolved manifest and SHA-256 evidence. No bootability
   claim follows from compilation alone.

The job timeout is six hours; first sync plus compilation may exceed it.
For a slow connection or long build, use a persistent dedicated host and
perform the documented build steps directly, retaining the source checkout
between attempts. Cloud compute, network and artifact storage can incur costs.
No cloud account, runner or billing authorization is created by this workflow.

Cuttlefish compilation can also be selected; VM boot validation is separate.
A system image alone is not a complete Cuttlefish boot bundle.
