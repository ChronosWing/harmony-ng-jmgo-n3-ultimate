## JMGO N3 Ultimate v0.3.1

- One self-contained Harmony-NG plugin: native BLE wake, TCP power-off, and paired Google TV Remote v2 direct HDMI1/HDMI2. No separate Android TV plugin, ESP32, MQTT or persistent ADB required.
- Pair once using the projector's on-screen PIN. Unique local client identity, projector key pinning, bounded asynchronous TLS worker, and reconnect after wake.
- Direct inputs may be queued during a cold wake and are cancelled by shutdown. Legacy Google TV home-screen macro remains opt-in.
- Fixed native TCP port 9005 (no user-facing port field); existing saved port values are ignored.
- Shared Harmony-NG plugin API, hostname support, improved error handling, cancellation and release retries.

The contributor confirmed both direct HDMI commands on physical JMGO hardware in v0.3.0 and reported v0.3.1 working after upgrading. 27 simulation groups and real loopback TLS/PIN/HDMI/reconnect/key-mismatch checks passed. MIPS Hub and Linux x86-64 builds succeeded; the provided install archive targets v4-time64 and requires the firmware's libbearssl.so.0. ARM builds, controlled long-standby timing, and the full Unix-datagram integration suite remain unverified locally. No power/input telemetry is claimed.

Install over the existing JMGO plugin, preserve the device and activity mappings, leave automatic legacy HDMI1 navigation off, and pair if not previously paired. New devices receive both discrete input commands by default; existing devices can add missing defaults.
