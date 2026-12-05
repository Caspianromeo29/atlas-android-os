# Security policy

## Supported versions

Atlas OS has no published, verified binary release and currently has no supported
production version. The repository is experimental source material.

## Reporting

Please avoid posting exploitable details or private keys in public issues.
Use GitHub's private vulnerability reporting feature if it is enabled on this repository;
otherwise contact the repository maintainer privately through an available channel.

## Principles

- Keep SELinux enforcing; do not disable verified boot to conceal integration errors.
- Never ship development signing keys in a public release.
- Do not weaken USB debugging authentication or Android application sandboxing.
- Do not imply that a GSI is compatible with a device without an actual test.
- Never commit proprietary firmware, credentials, or user data.
