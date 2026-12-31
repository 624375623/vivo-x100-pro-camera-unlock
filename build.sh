#!/usr/bin/env bash
set -euo pipefail

# 依赖：
#   - JDK 17
#   - Android SDK build-tools（zipalign / apksigner）
#   - apktool 2.11.1（可用 APKTOOL_JAR 指定）
#
# 说明：apktool-project/smali 已包含全部编译后的 smali（含手工维护的核心 Hook）。
#       java/ 目录仅作为可读源码参考，构建时不再用 java/ 重新生成 smali，避免旧源码覆盖新实现。
ROOT="$(cd "$(dirname "$0")" && pwd)"
WORK="$ROOT/.build"
: "${ANDROID_HOME:=$HOME/android-sdk}"
: "${BUILD_TOOLS:=$ANDROID_HOME/build-tools/36.0.0}"
: "${APKTOOL_JAR:=$ROOT/tools/apktool-cli-2.11.1.jar}"
: "${KEYSTORE:=$ROOT/unlock.jks}"
: "${KS_PASS:=123456}"
: "${KEY_ALIAS:=unlock}"

rm -rf "$WORK"
mkdir -p "$WORK"
java -jar "$APKTOOL_JAR" b "$ROOT/apktool-project" -o "$WORK/unsigned.apk"
"$BUILD_TOOLS/zipalign" -f -p 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" sign --ks "$KEYSTORE" --ks-pass "pass:$KS_PASS" \
  --key-pass "pass:$KS_PASS" --ks-key-alias "$KEY_ALIAS" \
  --out "$ROOT/vivoX100Pro相机增强.apk" "$WORK/aligned.apk"
"$BUILD_TOOLS/apksigner" verify "$ROOT/vivoX100Pro相机增强.apk"
echo "构建完成：$ROOT/vivoX100Pro相机增强.apk"
