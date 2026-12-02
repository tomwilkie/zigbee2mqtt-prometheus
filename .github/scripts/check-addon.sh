#!/usr/bin/env bash
# Checks that the add-on's files agree with its config.json:
#   - the top CHANGELOG.md entry is for the current version
#   - the version is <zigbee2mqtt tag>-<fork sha>[-N], matching the fork commit
#     pinned in build/versions.json
#   - the pinned base image is the one for that Zigbee2MQTT release
set -euo pipefail

cd "$(dirname "$0")/../.."

config=zigbee2mqtt-prometheus/config.json
changelog=zigbee2mqtt-prometheus/CHANGELOG.md
versions=build/versions.json

status=0
fail() {
  echo "::error file=$1::$2"
  status=1
}

version=$(jq -r .version "${config}")
tag=$(jq -r .zigbee2mqtt.tag "${versions}")
fork_sha=$(jq -r .zigbee2mqtt.fork_sha "${versions}")
base_image=$(jq -r .base_image "${versions}")
echo "version=${version} zigbee2mqtt=${tag} fork_sha=${fork_sha} base_image=${base_image}"

top=$(grep -m1 '^## ' "${changelog}" || true)
if [[ "${top}" != "## ${version}" ]]; then
  fail "${changelog}" "Top entry is '${top}', expected '## ${version}'"
fi

if [[ "${version}" != "${tag}-"* ]]; then
  fail "${config}" "Version ${version} does not start with the pinned Zigbee2MQTT tag ${tag}"
else
  rest=${version#"${tag}-"}
  sha=${rest%%-*}
  if [[ -z "${sha}" || "${fork_sha}" != "${sha}"* ]]; then
    fail "${config}" "Version ${version} does not match the pinned fork commit ${fork_sha}"
  fi
fi

if [[ "${base_image##*:}" != "${tag}-"* ]]; then
  fail "${versions}" "Base image ${base_image} is not for Zigbee2MQTT ${tag}"
fi

exit "${status}"
