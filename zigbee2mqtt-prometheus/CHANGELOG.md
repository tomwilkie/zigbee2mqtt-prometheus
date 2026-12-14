# Changelog

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/).

Versions follow the upstream Zigbee2MQTT release this build is based on, followed by a build
number that counts up from 1 for each release: `X.Y.Z.N`. Each entry names the commit of
[tomwilkie/zigbee2mqtt@prometheus-extension](https://github.com/tomwilkie/zigbee2mqtt/tree/prometheus-extension)
it is built from. Versions up to 2.14.4-c1b04479 were `X.Y.Z-<sha>`.

## 2.14.4.1

- The same build as 2.14.4-c1b04479, renumbered so that Home Assistant offers it as an update. Home
  Assistant reads `-c1b04479` as a pre-release tag and compares the hashes as text, so it didn't
  count 2.14.4-c1b04479 as newer than 2.14.4-36489a19. Built from fork commit `c1b04479`.

## 2.14.4-c1b04479

- `zigbee2mqtt_device_availability` now reports the state that Zigbee2MQTT's availability check
  last published, so it matches Home Assistant. It no longer drops to 0 for quiet routers between
  the timeout and the ping that refreshes them. Devices with availability turned off no longer
  have a series. ([#8](https://github.com/tomwilkie/zigbee2mqtt-prometheus/issues/8))
- `zigbee2mqtt_device_messages_sent_total` has a `status` label (`success` or `failure`). Use
  `sum without (status)` for the old totals.
  ([#9](https://github.com/tomwilkie/zigbee2mqtt-prometheus/issues/9))
- `zigbee2mqtt_adapter_retries_total` has an `ieee_address` label, empty when the adapter doesn't
  know the device. ([#10](https://github.com/tomwilkie/zigbee2mqtt-prometheus/issues/10))
- New Z-Stack metrics:
  - `zigbee2mqtt_adapter_data_confirms_total{adapter_type, status, ieee_address}`: every data
    confirm, including successes and the last attempt; `TIMEOUT` when none arrived.
    ([#22](https://github.com/tomwilkie/zigbee2mqtt-prometheus/issues/22))
  - `zigbee2mqtt_adapter_send_queue_length`: the send queue's depth as each unicast send starts,
    including the send itself. ([#23](https://github.com/tomwilkie/zigbee2mqtt-prometheus/issues/23))
  - `zigbee2mqtt_adapter_route_indications_total{adapter_type, type}` (`source_route` or
    `many_to_one`), `zigbee2mqtt_adapter_source_route_relays` (relays on each source route) and
    `zigbee2mqtt_adapter_route_discoveries_total`.
    ([#24](https://github.com/tomwilkie/zigbee2mqtt-prometheus/issues/24))

## 2.14.4-36489a19

- Zigbee2MQTT 2.14.3 → 2.14.4, and zigbee-herdsman v11.2.0 → v11.3.0, the version 2.14.4 pins.
  No new `breaking_versions` entry, so this is a normal update. The herdsman commit rebased
  cleanly. The exporter commit only conflicted in `package.json`, where upstream bumped
  neighbouring dependencies; its code is unchanged and its 35 tests pass, along with the rest of
  the z2m suite (917).
- Zigbee2MQTT re-indented `pnpm-workspace.yaml` to four spaces. `scripts/rebase.sh` now matches
  the indentation already in the file when it allow-lists the pinned zigbee-herdsman commit,
  rather than assuming two spaces.
- The add-on definition's only upstream change is its version
  ([hassio-zigbee2mqtt@60086166](https://github.com/zigbee2mqtt/hassio-zigbee2mqtt/commits/60086166cc5b2c4ea1308f536c8fc5f845d0c228/zigbee2mqtt/config.json)).

## 2.14.3-1e533e0a

- Zigbee2MQTT 2.14.2 → 2.14.3, and zigbee-herdsman v10.10.0 → v11.2.0, the version 2.14.3 pins.
  No new `breaking_versions` entry, so this is a normal update. The herdsman commit rebased
  cleanly. The exporter commit only conflicted in `package.json`, where upstream bumped
  neighbouring dependencies; its code is unchanged and its 35 tests pass, along with the rest of
  the z2m suite (894).
- The official add-on's 2.14.3-1 image requires a patched Node.js (CVE-2026-111497); this build
  inherits it from that base image. The add-on definition's only other upstream change is its
  version
  ([hassio-zigbee2mqtt@92c4f1bc](https://github.com/zigbee2mqtt/hassio-zigbee2mqtt/commits/92c4f1bc2f156fcfe7ae24b648fc942104ce287b/zigbee2mqtt/config.json)).

## 2.14.2-07ae9849

- Zigbee2MQTT 2.14.1 → 2.14.2, and zigbee-herdsman v10.9.2 → v10.10.0 — the version 2.14.2 pins,
  not herdsman's latest release (v11.0.3). No new `breaking_versions` entry, so this is a normal
  update. The exporter rebased with only a `package.json` conflict (upstream bumped neighbouring
  dependencies); its code is unchanged and its 35 tests pass, along with the rest of the z2m
  suite (877).
- Zigbee2MQTT moved from pnpm 10 to 11, which refuses to run a git-hosted dependency's build
  script unless it is listed in `allowBuilds`. The fork's `pnpm-workspace.yaml` now allow-lists
  the pinned zigbee-herdsman commit, and `build/Dockerfile` copies that file into the deps stage.
- Re-synced the add-on definition from the official add-on: `/ssl` is now mounted read-only, so
  certificates kept there can be used for MQTT and the frontend, and the add-on-config map type
  is renamed `addon_config` → `app_config` with the same `/addon_config` path
  ([hassio-zigbee2mqtt@4af4f380](https://github.com/zigbee2mqtt/hassio-zigbee2mqtt/commits/4af4f3808466a2d0aa1aaf4f82975d3afe404290/zigbee2mqtt/config.json)).
  `DOCS.md` gains the matching note
  ([hassio-zigbee2mqtt@deced454](https://github.com/zigbee2mqtt/hassio-zigbee2mqtt/commits/deced45412c47b54703799023d2d1ecd7ac681f8/zigbee2mqtt/DOCS.md)).

## 2.14.1-693372ec

- Zigbee2MQTT 2.13.0 → 2.14.1, and zigbee-herdsman v10.8.0 → v10.9.2 — the version 2.14.1 pins,
  not herdsman's latest release (v10.9.3). 2.14.1 is a hotfix over 2.14.0 correcting inverted
  cover states; neither release adds a `breaking_versions` entry, so this is a normal update.
- Rebasing the exporter needed two fixups, both upstream refactors rather than behaviour changes:
  `Zigbee2MQTTSettings` became a `type` instead of an `interface`, and the `object-assign-deep`
  dependency was dropped. The `prometheus_exporter` settings entry and the `prom-client`
  dependency were re-applied onto those new shapes; the exporter's own code is unchanged and its
  35 tests still pass.
- The image build now compiles native addons with LTO off (`CFLAGS`/`CXXFLAGS`/`LDFLAGS=-fno-lto`
  in `build/Dockerfile`). herdsman v10.9.x patches `@serialport/bindings-cpp` for Node v26.3+
  ([#1856](https://github.com/Koenkk/zigbee-herdsman/pull/1856)), so pnpm stores it under a
  directory named `...patch_hash=<sha>`; the base image's Node is built with `enable_lto`, and
  GCC's lto-wrapper drives its link through a generated makefile that reads the `=` in that path
  as a variable assignment and fails. Only the build changed — the binding still loads and
  enumerates ports in the finished image.
- Re-synced the serial-port discovery instructions in `DOCS.md` from the official add-on, which
  had gone stale: they now point at **Settings → System → Hardware → ⋮ → System hardware**
  ([hassio-zigbee2mqtt@da1992fd](https://github.com/zigbee2mqtt/hassio-zigbee2mqtt/commits/da1992fd25d7a2b12b186509f881f8ea8dc12ec9/zigbee2mqtt/DOCS.md)).
  Upstream's `config.json` moved too, but only its own `version` field, so our copy needed no
  change beyond the version bump.

## 2.13.0-1e1df702-2

- The sidebar icon is now `mdi:zigbee` (was `mdi:chart-line`), matching the official add-on.
  It can't be `logo.png`: `panel_icon` takes an MDI icon name, and the frontend component that
  renders it resolves `prefix:name` against MDI or a registered custom iconset — it has no path to
  rendering an image. `icon.png`/`logo.png` appear on the add-on store card and add-on page only.
- Packaging only. The image is the one published for `2.13.0-1e1df702`, re-tagged rather than
  rebuilt (`docker buildx imagetools create`), so the amd64 manifest digest is unchanged. The
  version bump exists solely because the Supervisor pulls `<image>:<version>` and an installed
  add-on keeps its metadata until it is updated.

## 2.13.0-1e1df702

- No functional change: both fork branches were rewritten to sign their commits, so the
  zigbee-herdsman pin moved to the re-signed commit
  ([244a2b29](https://github.com/tomwilkie/zigbee-herdsman/commit/244a2b294075ee2c0dbe724ec8fe1dbbcc1361ee))
  and the image was rebuilt against it.

## 2.13.0-446c918e

- `prometheus_exporter` is now in Zigbee2MQTT's settings schema (added to
  [#31645](https://github.com/Koenkk/zigbee2mqtt/pull/31645)), so it can be set via
  `ZIGBEE2MQTT_CONFIG_*` env vars and shows up in the Zigbee2MQTT frontend's settings page.
- The add-on forwards its `prometheus_exporter` option through those env vars as well as into
  `configuration.yaml`, so the setting now also applies on a brand new install's first start,
  via the config that onboarding writes.

## 2.13.0-dd6a6b19-2

- The Prometheus exporter is now an add-on option and is **enabled by default**. Previously it
  followed Zigbee2MQTT's default of disabled and could only be turned on by hand-editing
  `configuration.yaml`, since the add-on entrypoint has no way to reach the setting.
- On a brand new install the setting is applied from the second start onwards, so that onboarding
  can create `configuration.yaml` first.

## 2.13.0-dd6a6b19

- Rebased onto Zigbee2MQTT `2.13.0` and zigbee-herdsman `v10.8.0`
  ([tomwilkie/zigbee-herdsman@3bcdc1c3](https://github.com/tomwilkie/zigbee-herdsman/commit/3bcdc1c37d46846fbfee1a157cade264847221df)).
- The herdsman fork is now pinned by commit rather than by branch, so builds are reproducible.
- The image is now built on the official *stable* add-on image for the matching release
  (`ghcr.io/zigbee2mqtt/zigbee2mqtt-amd64:2.13.0-1`) instead of the `:edge` tag, which tracks
  upstream `dev` and so moved the wrapper and Node version under a stable overlay.
- Add-on configuration moved out of the Zigbee2MQTT fork into
  [tomwilkie/zigbee2mqtt-prometheus](https://github.com/tomwilkie/zigbee2mqtt-prometheus), which is
  now a Home Assistant add-on repository.

## 2.12.1-dev-3bdd159

- Prometheus exporter test builds, published from the fork branch directly.
