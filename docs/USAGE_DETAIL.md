# 详细使用文档

## 1. 环境准备
1. 安装 Flutter SDK（建议与 `.fvmrc` 对齐）
2. 安装 Android Studio / Xcode
3. 配置真机调试签名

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
- iOS 构建失败：检查 Xcode 和证书
- Android 打包失败：检查 JDK、SDK、NDK 配置
