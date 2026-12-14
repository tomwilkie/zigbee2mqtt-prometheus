#!/usr/bin/env bash
# Checks that the add-on's files agree with its config.json:
#   - the top CHANGELOG.md entry is for the current version
#   - the version is <zigbee2mqtt tag>.<build>, with <build> a positive integer. A commit
#     hash suffix (as in 2.14.4-c1b04479) is refused: Home Assistant compares versions with
#     AwesomeVersion, which reads it as a pre-release tag and never sees an update.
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
base_image=$(jq -r .base_image "${versions}")
echo "version=${version} zigbee2mqtt=${tag} base_image=${base_image}"

top=$(grep -m1 '^## ' "${changelog}" || true)
if [[ "${top}" != "## ${version}" ]]; then
  fail "${changelog}" "Top entry is '${top}', expected '## ${version}'"
fi

if [[ ! "${version}" =~ ^"${tag}"\.[1-9][0-9]*$ ]]; then
  fail "${config}" "Version ${version} is not ${tag}.<build>, for the pinned Zigbee2MQTT tag ${tag}"
fi

if [[ "${base_image##*:}" != "${tag}-"* ]]; then
  fail "${versions}" "Base image ${base_image} is not for Zigbee2MQTT ${tag}"
fi

exit "${status}"
