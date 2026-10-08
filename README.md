# Android Emulator without Android Studio

- [Download](https://developer.android.com/studio#command-line-tools-only) Command line tools only
- Inspired from [emulator-install-using-avdmanager](https://gist.github.com/mrk-han/66ac1a724456cadf1c93f4218c6060ae)
- [Android CLI](https://developer.android.com/tools/agents/android-cli)

**Directory Structure**
```
$ANDROID_SDK_ROOT/
├── bin/
├── build-tools/
|   └── 37.0.0/
├── cmdline-tools/
|   └── latest/
|   |   └── bin/
|   |       ├── android
|   |       ├── avdmanager
|   |       ├── sdkmanager
|   |       ├── ...
|   └── tools/
|       └── bin/
|           ├── avdmanager
|           ├── sdkmanager
|           ├── ...
|── emulator/
|── licenses/
|── platform-tools/
|   ├─ adb
|   ├─ fastboot
|   ├─ ...
|── platforms/
|   └─ android-37.2/
|── system-images/
|   └─ android-37.2/
```


- Download and call init.sh to set PATH for SDK
```sh
bin/download.sh
```
```sh
source bin/init.sh
```
```sh
android sdk list --all --all-versions
android sdk update
avdmanager list
```

- Install packages for Android
```sh
bin/install.sh android-37.2 google_apis_ps16k arm64-v8a
```

- Restart adb
```sh
bin/restart.sh
```

- Start emulator
```sh
bin/start.sh android-37.2
```
```sh
bin/start.sh android-37.2 -no-boot-anim -debug init,metrics -timezone Europe/Warsaw
```

- Debloat
```sh
bin/debloat.sh
```
