#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(tr -d '[:space:]' < "$repo_root/VERSION")"
android_root="$repo_root/client/android"
sdk_root="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-/Volumes/ssd/work/.codex/bin/android-sdk}}"
java_home="${JAVA_HOME:-}"

if [[ -z "$java_home" ]]; then
  if [[ -d /Volumes/ssd/work/.codex/bin/openjdk-17/jdk-17.jdk/Contents/Home ]]; then
    java_home="/Volumes/ssd/work/.codex/bin/openjdk-17/jdk-17.jdk/Contents/Home"
  elif [[ -d /Volumes/ssd/work/.codex/bin/openjdk-17/Contents/Home ]]; then
    java_home="/Volumes/ssd/work/.codex/bin/openjdk-17/Contents/Home"
  elif [[ -d /Volumes/ssd/work/.codex/bin/openjdk-17 ]]; then
    java_home="/Volumes/ssd/work/.codex/bin/openjdk-17"
  fi
fi

if [[ -z "$java_home" ]]; then
  if [[ -d /opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ]]; then
    java_home="/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home"
  elif [[ -d /Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home ]]; then
    java_home="/Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home"
  fi
fi

if [[ -z "$java_home" || ! -x "$java_home/bin/java" ]]; then
  echo "build-android-client: missing JDK 17. Install openjdk@17 or Temurin." >&2
  exit 1
fi

sdkmanager_bin="$sdk_root/cmdline-tools/latest/bin/sdkmanager"
if [[ ! -x "$sdkmanager_bin" ]]; then
  echo "build-android-client: missing Android command-line tools at $sdkmanager_bin" >&2
  exit 1
fi

export JAVA_HOME="$java_home"
export ANDROID_HOME="$sdk_root"
export ANDROID_SDK_ROOT="$sdk_root"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"

yes | "$sdkmanager_bin" --licenses >/dev/null || true
"$sdkmanager_bin" "platform-tools" "platforms;android-36" "build-tools;36.0.0" >/dev/null

if [[ -d "$ANDROID_HOME/build-tools/36.0.0" ]]; then
  export PATH="$ANDROID_HOME/build-tools/36.0.0:$PATH"
else
  latest_build_tools="$(find "$ANDROID_HOME/build-tools" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | sort -V | tail -n 1 || true)"
  if [[ -n "$latest_build_tools" ]]; then
    export PATH="$latest_build_tools:$PATH"
  fi
fi

mkdir -p "$android_root/app/src/main/assets/web" "$repo_root/packages/android"
cp -R "$repo_root/client/web/." "$android_root/app/src/main/assets/web/"

cd "$android_root"
if command -v gradle >/dev/null 2>&1; then
  gradle_cmd="$(command -v gradle)"
elif [[ -x /Volumes/ssd/work/.codex/bin/gradle-8.14.1/bin/gradle ]]; then
  gradle_cmd="/Volumes/ssd/work/.codex/bin/gradle-8.14.1/bin/gradle"
else
  echo "build-android-client: missing Gradle. Install Gradle or unpack it under /Volumes/ssd/work/.codex/bin/gradle-8.14.1." >&2
  exit 1
fi

"$gradle_cmd" --no-daemon assembleDebug

apk_src="$android_root/app/build/outputs/apk/debug/app-debug.apk"
apk_dst="$repo_root/packages/daguanjia-client-android-${version}-debug.apk"
cp "$apk_src" "$apk_dst"
echo "$apk_dst"
