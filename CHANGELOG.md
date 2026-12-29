# Changelog

## 0.3.1

- Remove configurable native TCP port; always use 9005 and ignore old saved port values.
- Record contributor-confirmed direct HDMI1/HDMI2 on v0.3.0 and successful v0.3.1 upgrade.

## 0.3.0 (local candidate)

- Built-in authenticated Google TV Remote v2 worker with private identity and per-projector key pin; no separate plugin.
- Native direct HDMI1/2, automatic connect after wake, shutdown cancellation.
- Legacy HDMI1 macro retained explicitly. Real loopback TLS tests and native simulator; hardware validation pending.

## 0.2.0 (local candidate)

- Shared plugin API, hostname support, and standard marketplace build.
- Avoid automatic HDMI navigation on already-reachable projector.
- Cold-wake input coalescing, bounded readiness waits, shutdown cancellation, error handling and release retries.
- Legacy home-screen macro opt-in; document paired Android TV direct HDMI1/2 selection.
- Expanded simulation tests; hardware validation pending.

## 0.1.3

- Adaptive, nonblocking TCP readiness checks before HDMI1 navigation.
- Retain native BLE wake, TCP control, corrected HDMI1 macro, and cancellation.
- First public release; original compiled executable reproduced exactly.
