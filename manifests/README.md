# Upstream AOSP manifests

Atlas OS does not require separate empty Git repositories or placeholder project
URLs. Its host workflow checks out the official AOSP manifest using the revision
`refs/tags/android-16.0.0_r4`, then stages this repository's product files.

After completing a successful checkout, generate a revision-pinned manifest snapshot
with `repo manifest -r -o <snapshot.xml>` from the AOSP directory and attach it to
a verified release. The tag itself and full Git commit hashes should be recorded
with build evidence. This repository does not pretend that such a snapshot exists yet.
