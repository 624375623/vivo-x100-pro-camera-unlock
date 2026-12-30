# vivo X100 Pro 相机增强模块（LSPosed）

适用机型：vivo X100 Pro（V2324A / PD2324），相机 `com.android.camera` 13.0.50.x。
当前版本：v1.7.30。

## 功能

- 水印、滤镜与 LUT 扩展解锁（含三丽鸥、Zsiga 等模板兼容）
- 人像模式只保留「风格」入口，不注入滤镜面板
- 前置人像「风格」按钮与风格列表解锁
- 修复前置人像风格切换不生效、闪退等问题
- 应用图标更新为 X100 Pro 风格

## 目录结构

- `apktool-project/`：apktool 工程（Manifest、资源、smali 代码）
  - `smali/com/vivo/camera/unlock/`：模块 smali 实现（`HookInstaller.smali` 为手工维护的核心 Hook 装配）
  - `smali_classes2/`：Xposed API 等辅助类
  - `assets/`：模块使用的图标、LUT 等素材
- `java/`：可由 Java 编译生成 smali 的源码（`StyleHook`、`HookUtil`、`WatermarkHook` 等）
- `java-stubs/`：编译期使用的 Xposed API / Android 桩类
- `build.sh`：Java → smali → apktool 打包 → zipalign → apksigner 一键构建脚本

## 构建

```bash
export ANDROID_HOME=$HOME/android-sdk
export JAVA_HOME=/path/to/jdk-17
export PATH=$JAVA_HOME/bin:$PATH
# 将 apktool-cli-2.11.1.jar、smali-baksmali-3.0.9.jar 放入 tools/，或通过环境变量指定
./build.sh
```

首次签名需要一个 keystore（脚本默认读取根目录 `unlock.jks`，alias `unlock`，密码 `123456`）：

```bash
keytool -genkeypair -keystore unlock.jks -alias unlock -storepass 123456 -keypass 123456 \
  -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=vivoCameraUnlock"
```

## 开源说明与免责声明

- **仅用于个人学习、研究与自用设备调试**，不得用于商业用途或非法用途。
- 本项目不修改、不重打包 vivo 相机 APK，仅通过 LSPosed/Xposed 在运行时进行 Hook。
- 与 vivo 官方无任何关联，未获官方授权或认可；`vivo`、`X100 Pro` 等商标归其权利人所有。
- `assets/` 中部分素材来自相机资源，仅用于本机功能兼容；如公开发布仓库，请自行确认素材授权，或使用自己的素材替换。
- **不要提交或分发 `unlock.jks` 签名密钥、原厂 APK 和设备日志。**
- 代码部分采用 MIT License（见 `LICENSE`）；第三方素材与商标不包含在 MIT 授权范围内。
