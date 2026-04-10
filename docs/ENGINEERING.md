# 工程开发文档

## 启动
```bash
./scripts/run_dev.sh
```

## 代码质量
```bash
./scripts/quality_gate.sh
```

## 构建
```bash
./scripts/build_android.sh dev apk
./scripts/build_android.sh staging appbundle
./scripts/build_ios.sh prod
```

## CI 建议流程
1. `./scripts/bootstrap.sh`
2. `./scripts/quality_gate.sh`
3. `./scripts/build_android.sh prod appbundle`
4. `./scripts/build_ios.sh prod`
