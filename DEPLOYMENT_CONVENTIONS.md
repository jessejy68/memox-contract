# 部署目录与命名约定

## 目录职责

| 目录 | 角色 | 谁写 | 是否可改 |
|---|---|---|---|
| `deploy-config/{chain}/{env}.json` | **输入配置**：Admin、Signer、Router、WETH、PairInitCodeHash、可选的已部署地址 | 人工维护 | 部署前确定，部署后不要改 |
| `deployments/{chain}/{env}.json` | **全量部署输出**：`Deploy.s.sol` 部署出的 Core/Factory/Helper/Vesting 地址 | `Deployer.save()` 自动写 | 只读记录 |
| `deployments/{chain}/helper-{env}.json` | **Helper 升级输出**：新 Helper 地址、Core、Router、WETH、PairInitCodeHash、区块号 | `DeployNewHelper.s.sol` 自动写 | 只读记录 |
| `broadcast/{脚本}/{chainId}/run-latest.json` | Foundry 广播明细：每笔交易的 hash、地址、receipt、区块号 | Foundry 自动写 | 只读记录 |

## 链别名与 chainId

| chainId | 目录名 |
|---|---|
| 84532 | `base_sepolia` |
| 8453 | `base` |

## 环境（env）语义

| env | 用途 |
|---|---|
| `dev` | 本地/个人开发 |
| `test` | 团队测试部署 |
| `e2e` | 端到端验收部署（推荐用于当前 Base Sepolia 验收） |
| `prod` | 主网生产 |

规则：

1. **每次部署必须显式传 `PROJECT_NAME` 和 `ENVIRONMENT`**，不要依赖默认值。
2. 同一套部署后续操作必须沿用同一个 env。
3. 新的一轮部署使用新的 env 名（例如 `e2e2`）或先归档旧记录，**不要覆盖已有记录**。

## 当前 Base Sepolia 验收约定

- 输入配置：`deploy-config/base_sepolia/e2e.json`
- 全量部署记录：`deployments/base_sepolia/e2e.json`
- Helper 升级记录：`deployments/base_sepolia/helper-e2e.json`
- 广播记录：
  - `broadcast/Deploy.s.sol/84532/run-latest.json`
  - `broadcast/DeployNewHelper.s.sol/84532/run-latest.json`

## 命令约定

### 全量部署

```bash
PROJECT_NAME=base_sepolia/ ENVIRONMENT=e2e \
forge script script/Deploy.s.sol:DeployScript \
  --rpc-url "$BASE_SEPOLIA_RPC" --broadcast --slow
```

### 只升级 Helper

```bash
MEME_CORE=<现有 Core 代理地址> \
PROJECT_NAME=base_sepolia/ ENVIRONMENT=e2e \
forge script script/DeployNewHelper.s.sol \
  --rpc-url "$BASE_SEPOLIA_RPC" --broadcast --slow
```

成功后生成 `deployments/base_sepolia/helper-e2e.json`。

## 地址以链上为准

记录文件只是辅助，最终以链上读取为准：

```bash
cast call "$CORE" "helper()(address)"  --rpc-url "$RPC"
cast call "$CORE" "factory()(address)" --rpc-url "$RPC"
cast call "$CORE" "vesting()(address)" --rpc-url "$RPC"
```

后续更新后端/前端配置时，以这些链上返回值或最新的 `helper-{env}.json` 为准，不要从旧的 `deployments/{chain}/test.json` 推断。
