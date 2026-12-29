# ESP32 protocol provenance (sanitized source reference)

This is a source reference from the original JMGON3Ult-MQTT-Remote archive supplied for the native Harmony-NG plugin. It is provided under the original MIT license in this directory so reviewers can inspect the wake advertisement, TCP key bytes and navigation timing.

Original archive SHA-256: `8e7ed94204af7111f3a660b2e1373beedd4be55abe96e8ee8ca54e8f1337fcc3`.
Original `src/main.cpp` SHA-256: `30db6803d693c73cc8a432adb7838d041751d8be21ff946c4f808096eb91d6b1`.

The only source differences are replacement of the real projector Bluetooth address (in the comment and five wake payloads) with the locally administered example address `02:00:00:00:00:01`. The six bytes still appear in reverse order. No credential configuration, network addresses, firmware binaries, or local history are included. The original MIT notice is retained without modification.

This is a historical protocol reference, not a standalone ready-to-flash ESP32 release; it intentionally omits local `secrets.h`. The Harmony-NG port uses a configured projector MAC and its own implementation, including corrections to the HDMI1 navigation sequence tested on the N3 Ultimate.
