#!/usr/bin/env bash
# Build the standalone Android app (no private Matrix Bridge checkout).
# Without PICO_ANDROID_* signing env vars gradle emits an unsigned release
# APK, which common/sign-apks.sh signs in place.
set -euo pipefail

here="$(dirname "$0")"
exec "$here/../../common/gradle-release.sh" "$here/source/apps/android" :app:assembleRelease
