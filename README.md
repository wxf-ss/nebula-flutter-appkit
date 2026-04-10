# Nebula Flutter AppKit

一个可直接用于企业级 Flutter APP 开发的仓库模板，内置：
- 多环境（`dev` / `staging` / `prod`）
- 版本与构建信息管理
- 调试控制台（vconsole-like）与测试面板
- 一键启动、构建、打包脚本

## 快速开始

```bash
# 1) 安装 Flutter SDK 后执行
./scripts/bootstrap.sh

# 2) 开发环境启动
./scripts/run_dev.sh

# 3) 打包 Android（dev/staging/prod）
./scripts/build_android.sh dev apk
./scripts/build_android.sh prod appbundle
```

## 文档
- 详细项目说明：`docs/PROJECT_DETAIL.md`
- 详细使用文档：`docs/USAGE_DETAIL.md`
- 工程开发文档：`docs/ENGINEERING.md`
- API 字段规范：`docs/API_SPEC.md`
