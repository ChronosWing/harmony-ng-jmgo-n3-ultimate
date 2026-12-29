# Official marketplace submission

[Harmony-NG/harmony-ng-plugins PR #126](https://github.com/Harmony-NG/harmony-ng-plugins/pull/126)
is the upstream submission. The independent catalog is repository.json. v0.3.1
addresses the initial review with the shared headers, normal build_c pipeline,
hostname support, native wake cancellation/deferred input, opt-in legacy
navigation, and built-in authenticated Google TV Remote v2 HDMI selection.

The contributor confirmed direct HDMI1/2 on physical JMGO hardware with
v0.3.0 and confirmed v0.3.1 worked after upgrading. 27 virtual-clock regression
groups and real loopback TLS/POLO tests passed; MIPS and Linux x86-64 builds
passed. The full native Unix-datagram suite remains unrun in the local sandbox;
ARM builds and long-standby timing remain to be independently verified.
There is no verified power/input telemetry. See README for limitations.
Upstream CI and maintainer acceptance are separate from our standalone release.

The historical initial candidate patch under marketplace/ is superseded by
the current PR head; do not apply it for v0.3.1.
