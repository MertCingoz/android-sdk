#!/usr/bin/env sh
set -o nounset

export "ANDROID_HOME=$PWD"
export "ANDROID_SDK_ROOT=$PWD"
export "PATH=$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin"
export "PATH=$PATH:$ANDROID_SDK_ROOT/emulator"
export "PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools"

if [ ! -x "$PWD/cmdline-tools/latest/bin/android" ]; then
  echo y | "$PWD/cmdline-tools/tools/bin/sdkmanager" --sdk_root="$PWD" "cmdline-tools;latest" >/dev/null
fi

android() {
  "$PWD/cmdline-tools/latest/bin/android" "--sdk=$PWD" --no-metrics "$@"
}

android sdk update
android sdk install cmdline-tools/latest emulator platform-tools build-tools/37.0.0
