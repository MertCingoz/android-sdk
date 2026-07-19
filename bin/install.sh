#!/usr/bin/env sh
set -o errexit -o nounset

source bin/init.sh

android sdk install "platforms/$1" "system-images/$1/$2/$3"
avdmanager --verbose create avd --force \
  --package "system-images;$1;$2;$3" \
  --name "$1" \
  --abi "$3" \
  --device "pixel_tablet"

sed -i '' 's/^hw\.keyboard=no/hw.keyboard=yes/' "$HOME/.android/avd/$1.avd/config.ini"
