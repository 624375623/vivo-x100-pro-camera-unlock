#!/usr/bin/env bash
set -euo pipefail

# 依赖：
#   - JDK 17
#   - Android SDK build-tools（zipalign / apksigner）与 android.jar
#   - apktool 2.11.1 与 smali/baksmali 3.0.9（可用 APKTOOL_JAR / SMALI_JAR 指定）
ROOT="$(cd "$(dirname "$0")" && pwd)"
WORK="$ROOT/.build"
: "${ANDROID_HOME:=$HOME/android-sdk}"
: "${ANDROID_JAR:=$ANDROID_HOME/platforms/android-35/android.jar}"
: "${BUILD_TOOLS:=$ANDROID_HOME/build-tools/35.0.1}"
: "${APKTOOL_JAR:=$ROOT/tools/apktool-cli-2.11.1.jar}"
: "${SMALI_JAR:=$ROOT/tools/smali-baksmali-3.0.9.jar}"
: "${KEYSTORE:=$ROOT/unlock.jks}"
: "${KS_PASS:=123456}"
: "${KEY_ALIAS:=unlock}"

rm -rf "$WORK"
mkdir -p "$WORK/classes" "$WORK/dex" "$WORK/smali"
javac -source 8 -target 8 -encoding UTF-8 \
  -classpath "$ANDROID_JAR" \
  -d "$WORK/classes" \
  $(find "$ROOT/java-stubs" -name '*.java') \
  $(find "$ROOT/java/com/vivo/camera/unlock" -maxdepth 1 -name '*.java')
"$BUILD_TOOLS/d8" --min-api 29 --output "$WORK/dex" \
  "$WORK"/classes/de/robv/android/xposed/*.class \
  "$WORK"/classes/de/robv/android/xposed/callbacks/*.class \
  "$WORK"/classes/com/vivo/camera/unlock/*.class
java -cp "$SMALI_JAR" com.android.tools.smali.baksmali.Main d \
  "$WORK/dex/classes.dex" -o "$WORK/smali"
cp "$WORK"/smali/com/vivo/camera/unlock/*.smali \
  "$ROOT/apktool-project/smali/com/vivo/camera/unlock/"

java -jar "$APKTOOL_JAR" b "$ROOT/apktool-project" -o "$WORK/unsigned.apk"
"$BUILD_TOOLS/zipalign" -f 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" sign --ks "$KEYSTORE" --ks-pass "pass:$KS_PASS" \
  --key-pass "pass:$KS_PASS" --out "$ROOT/vivoX100Pro相机增强_unsigned-less.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" verify "$ROOT/vivoX100Pro相机增强_unsigned-less.apk"
echo "构建完成：$ROOT/vivoX100Pro相机增强_unsigned-less.apk"
