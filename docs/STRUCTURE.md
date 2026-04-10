# 目录结构规范

```text
nebula_flutter_appkit/
├── android/                     # Android 原生工程（由 flutter create 生成）
├── ios/                         # iOS 原生工程（由 flutter create 生成）
├── assets/
│   ├── fonts/
│   ├── icons/
│   ├── images/
│   └── lottie/
├── docs/
│   ├── API_SPEC.md
│   ├── ENGINEERING.md
│   ├── PROJECT_DETAIL.md
│   ├── STRUCTURE.md
│   └── USAGE_DETAIL.md
├── env/
│   ├── dev.json
│   ├── staging.json
│   └── prod.json
├── integration_test/
├── lib/
│   ├── app/
│   ├── bootstrap/
│   ├── core/
│   │   ├── config/
│   │   ├── constants/
│   │   ├── network/
│   │   └── utils/
│   ├── features/
│   │   ├── debug_tools/
│   │   └── home/
│   ├── shared/
│   ├── main.dart
│   ├── main_dev.dart
│   ├── main_staging.dart
│   └── main_prod.dart
├── scripts/
├── test/
├── tool/
│   └── version.yaml
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

约束：
- 环境参数只能放在 `env/*.json`
- 版本元数据必须维护在 `tool/version.yaml`
- 业务代码仅放在 `lib/features/*`
- 公共能力放 `lib/core/*` 与 `lib/shared/*`
