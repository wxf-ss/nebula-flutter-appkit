# API 字段与注释规范

## 统一请求头
- `X-App-Version`: APP 版本（示例：`1.0.0+1`）
- `X-Api-Version`: API 协议版本（示例：`v1`）
- `X-Env`: 当前环境（`dev|staging|prod`）
- `Authorization`: 访问令牌（`Bearer <token>`）

## 通用响应结构
```json
{
  "code": 0,
  "message": "ok",
  "traceId": "req-20260410-001",
  "data": {}
}
```

字段说明：
- `code` (int): 业务状态码，`0` 表示成功
- `message` (string): 错误或成功描述
- `traceId` (string): 请求链路跟踪 ID
- `data` (object|array|null): 业务数据载体

## 示例接口：健康检查
- Method: `GET`
- Path: `/health`
- Response.data 字段：
  - `serverTime` (string): 服务端时间
  - `status` (string): 服务状态（`UP|DOWN`）
