#!/usr/bin/env sh
set -o errexit -o nounset

source bin/init.sh

DEVICE=$(adb devices | grep 'emulator' | awk '{print $1}' | head -n 1)
eshell() {
    adb -s "$DEVICE" shell "$@" </dev/null
}

# Settings
eshell cmd uimode night yes
eshell settings put global development_settings_enabled 1
eshell settings put system show_touches 1
eshell settings put global window_animation_scale 0
eshell settings put global transition_animation_scale 0
eshell settings put global animator_duration_scale 0

#eshell pm list packages -d
#eshell am force-stop <package_name>
#eshell pm clear <package_name>
#eshell pm clear --cache-only <package_name>
#eshell pm disable <package_name>
#eshell pm disable-user --user 0 <package_name>
#eshell pm uninstall <package_name>
#eshell pm uninstall --user 0 <package_name>
#eshell kill [options] <package_name>
#eshell ps
#eshell kill [options] <pid>

disable() {
  echo "Disabling $1"
  eshell am force-stop "$1" || true
  eshell pm clear "$1" || true
  eshell pm disable-user --user 0 "$1" || true
}

packages=(
  com.android.camera2
  com.android.chrome
  com.android.devicelockcontroller
  com.android.nfc
  com.google.android.apps.accessibility.voiceaccess
  com.google.android.apps.docs
  com.google.android.apps.maps
  com.google.android.apps.photos
  com.google.android.apps.safetyhub
  com.google.android.apps.youtube.music
  com.google.android.calendar
  com.google.android.contacts
  com.google.android.deskclock
  com.google.android.documentsui
  com.google.android.gm
  com.google.android.gms.supervision
  com.google.android.googlequicksearchbox
  com.google.android.nfc
  com.google.android.projection.gearhead
  com.google.android.youtube

  com.google.android.apps.messaging
  com.google.android.dialer
  com.google.android.apps.wellbeing

  com.android.bips.auto_generated_rro_product__
  com.android.bluetoothmidiservice
  com.android.calllogbackup
  com.android.cameraextensions
  com.android.DeviceAsWebcam
  com.android.egg
  com.android.providers.contacts.auto_generated_rro_product__
  com.android.providers.partnerbookmarks
  com.android.providers.settings.auto_generated_rro_product__
  com.android.role.notes.enabled
  com.android.simappdialog.auto_generated_rro_product__
  com.android.systemui.accessibility.accessibilitymenu
  com.android.systemui.plugin.globalactions.wallet
  com.android.theme.font.notoserifsource
  com.android.traceur
  com.android.traceur.auto_generated_rro_product__
  com.android.virtualmachine.res
  com.google.android.adservices.api
  com.google.android.apps.restore
  com.google.android.apps.wallpaper
  com.google.android.as
  com.google.android.as.oss
  com.google.android.federatedcompute
  com.google.android.feedback
  com.google.android.markup
  com.google.android.marvin.talkback
  com.google.android.odad
  com.google.android.ondevicepersonalization.services
  com.google.android.onetimeinitializer
  com.google.android.safetycenter.resources
  com.google.android.soundpicker
  com.google.android.tag
  com.google.mainline.adservices
)

for pkg in "${packages[@]}"; do
  disable "$pkg"
done
