# 详细使用文档

## 1. 环境准备
1. 安装 Flutter SDK（建议与 `.fvmrc` 对齐，当前为 `3.24.5`）
2. 安装 Android Studio / Xcode
3. 配置真机调试签名

### 1.1 推荐安装方式（全局 flutter 命令）
```bash
brew install --cask flutter
flutter --version
```

### 1.2 若全局安装受权限限制（本项目可用方案）
当你遇到 `/usr/local/bin` 或 Homebrew 权限问题时，可使用本地安装方案（无需写系统目录）：

```bash
# 1) 下载与 .fvmrc 对齐版本
git clone --depth 1 --branch 3.24.5 https://github.com/flutter/flutter.git /tmp/flutter_3.24.5

# 2) 使用国内镜像初始化（中国网络环境推荐）
FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn \
PUB_HOSTED_URL=https://pub.flutter-io.cn \
/tmp/flutter_3.24.5/bin/flutter --version
```

后续在本项目中可直接使用：
```bash
FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn \
PUB_HOSTED_URL=https://pub.flutter-io.cn \
/tmp/flutter_3.24.5/bin/flutter pub get

FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn \
PUB_HOSTED_URL=https://pub.flutter-io.cn \
/tmp/flutter_3.24.5/bin/flutter test
```

## 2. 初始化
```bash
./scripts/bootstrap.sh
```

执行内容：
- 校验 Flutter 命令
- 获取依赖
- 输出当前环境、版本信息

## 3. 运行
```bash
./scripts/run_dev.sh
./scripts/run_staging.sh
./scripts/run_prod.sh
```

## 4. 构建与打包
```bash
# Android APK
./scripts/build_android.sh dev apk

# Android AAB
./scripts/build_android.sh prod appbundle

# iOS IPA（默认无签名，便于 CI）
./scripts/build_ios.sh prod
```

## 5. 调试工具使用
- Debug 模式首页右下角出现 `DEV` 按钮
- Console 页签可查看运行日志
- Test Panel 可执行模拟 API 测试并查看结果

## 6. 常见问题
- `flutter: command not found`：请先安装 Flutter 并加入 PATH
- `brew install --cask flutter` 失败且提示 `/usr/local/bin` 不可写：
  - 可先执行：
    - `sudo chown -R $USER /usr/local/bin /usr/local/Cellar`
    - `chmod u+w /usr/local/bin /usr/local/Cellar`
  - 或使用上方 `1.2` 的本地安装方案
- iOS 构建失败：检查 Xcode 和证书
- Android 打包失败：检查 JDK、SDK、NDK 配置
