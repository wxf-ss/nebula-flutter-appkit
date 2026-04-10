# 项目详细说明

## 1. 设计目标
- 建立标准化 Flutter APP 工程骨架
- 提供清晰的环境隔离与版本治理
- 保证开发调试能力（日志面板、测试面板）
- 脚本化项目全生命周期（启动、构建、打包、校验）

## 2. 目录规范
- `lib/bootstrap`: 启动编排与依赖初始化
- `lib/core/config`: 环境、版本、构建配置
- `lib/core/network`: API 协议与字段约定
- `lib/features`: 业务功能模块
- `lib/features/debug_tools`: 调试功能（Console/TestPanel）
- `env`: 环境变量文件（`dev/staging/prod`）
- `tool`: 构建版本与元数据
- `scripts`: 启动、构建、校验、版本脚本
- `docs`: 项目、工程、接口文档
- `test` / `integration_test`: 单测与集成测试

## 3. 环境治理
- 通过 `--dart-define-from-file=env/<env>.json` 注入环境参数
- 入口按环境拆分：`main_dev.dart`、`main_staging.dart`、`main_prod.dart`
- 所有运行时环境字段统一由 `AppEnv` 读取

## 4. 版本治理
- `pubspec.yaml` 维护应用版本（`x.y.z+build`）
- `tool/version.yaml` 维护工程版本基线、API 版本、最低支持信息
- `BuildInfo` 在运行时展示版本与构建元信息

## 5. 调试能力
- Debug 模式下显示开发工具入口
- 内置 Console 面板：查看应用运行日志
- 内置 Test Panel：模拟 API 请求，验证环境与网络流程
