# Official marketplace submission — JMGO N3 Ultimate

Official submission opened: [Harmony-NG/harmony-ng-plugins#126](https://github.com/Harmony-NG/harmony-ng-plugins/pull/126) for v0.1.3. Awaiting upstream CI and maintainer review. Independent marketplace catalog:
`repository.json` in this repository.

Target upstream: [Harmony-NG/harmony-ng-plugins](https://github.com/Harmony-NG/harmony-ng-plugins).
Reviewed upstream revision `8b54e16297a575ea9d3ea359c8067c84a572dabc` and
[core plugin guide](https://github.com/Harmony-NG/harmony-ng/blob/846a7b2255e3b27b1a7fba191eb614692219fe2e/docs/PLUGINS.md#publishing--distribution).

## Proposed PR title

Add JMGO N3 Ultimate native power/control plugin

## Proposed PR description

Independent local control with no cloud dependency. The standalone repository
contains the source, manifest, installation documentation, test results and
reproducible MIPS32 big-endian uClibc time64 build. The current target is only
`v4-time64`, Harmony-NG 4.1.0 or newer. No Linux ARM or x86 package is claimed.
See TEST-RESULTS.md for exact hardware and simulator evidence.

## Official integration checklist

- Add the plugin directory, manifest, C source and tests to the official fork.
- Set manifest `platforms: ["v4-time64"]` to avoid promising untested Linux builds.
- Add a conditional build to `build_plugins.sh` and tests to `scripts/run_host_tests.sh`.
- Ensure the build's packaged files include all license notices and any helper
  executable and documentation declared in the manifest.
- Build with pinned Bootlin 2026.08-1; commit identical generated bin files.
- Verify archive size below 500 KB unpacked, foreground lifecycle and IPC.
- Let official CI build/test, release and regenerate repository.json; do not
  hand-edit the official catalog. Open a separate PR for this plugin.

## Before upstream merge

- Confirm the adaptive TCP readiness → HDMI1 transition from long standby on v0.1.3.
- Run the real AF_UNIX/loopback fake-projector suite in upstream CI.

- Confirm upstream maintainers accept the platform limitation and packaging.
- No unsupported hardware state feedback or success acknowledgement is claimed.

The PR has been submitted; this is not acceptance into the official marketplace.

## Historical initial candidate patch (superseded by the PR)

[`jmgo-n3-ultimate-upstream-candidate.patch`](marketplace/jmgo-n3-ultimate-upstream-candidate.patch)
is a binary-inclusive Git format-patch against the pinned upstream revision.
Apply it on a separate branch of your fork at that revision:

```sh
git switch -c add-jmgo-n3-ultimate 8b54e16297a575ea9d3ea359c8067c84a572dabc
git am /path/to/jmgo-n3-ultimate-upstream-candidate.patch
```

The candidate passed `git apply --check` against the pinned revision, shell
syntax checks, the upstream Hub build script with only this plugin selected,
and archive checks (all declared files, byte content and executable binaries).
The rebuilt candidate binaries match the committed versions. Full upstream
CI had not run at the time of the initial patch. The current submission is the linked upstream pull request against upstream main at ba3c1c2; use its branch for review.
