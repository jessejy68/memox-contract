# 部署记录 / Deployment Evidence

> 本文件用于说明 Memox 合约的部署归属与迭代过程。所有数据均可在 Base 区块浏览器独立核验。

## 部署者

| 项目 | 值 |
|---|---|
| 部署地址 | `0xf9234defe30c7801837185584d5c986045a9a6e6` |
| 网络 | Base Mainnet (chainId 8453) |
| 合约源码 | 见仓库 `src/` |
| 部署脚本 | `script/Deploy.s.sol` |

## 当前生效合约地址

| 合约 | 地址 |
|---|---|
| MemeCore | `0xCd7974a718F9BF3077827076535dAE52255617A2` |
| MemeCoreImpl | `0xF0021d9d51580dFA3994Fcf013ca38D8720A87c4` |
| MemeFactory | `0x7E8db7526D7fd6519bDCB374f97Da698cF8b8a04` |
| MemeHelper | `0x395F4fcA2cA8E7C4bc3eb00b170e1a641ccaEDd8` |
| MemeVesting | `0xb91775F2Fa02607851e05dE4cfC6317b722E4f53` |
| MemeVestingImpl | `0xF192Eb40877549C82E8d9798E425F18b82097b7C` |

`MemeCore` 为 ERC1967 代理，`MemeCoreImpl` 为其实现合约；`MemeVesting` 同理。

## 部署历史（3 次迭代）

部署共进行 3 次，每次 9 笔交易，全部来自同一地址。前两次为迭代过程，第三次（2026-06-15）为当前生效版本。

### 2026-06-12 18:46　`run-1781261162837.json`

| # | 合约 | 地址 | 交易 |
|---|---|---|---|
| 1 | MEMEVesting | `0x398cb0460d5cb84a0ca2c3a71e15761d68b7c609` | [`0xff405469…`](https://basescan.org/tx/0xff4054696380cef6afab6d2c8280a258f3e6e478575ef1b1c3fce2b204b6125d) |
| 2 | MetaNodeCore | `0xb032ab6808c8b4af5fa397e1181eafd9ac1fd870` | [`0xc7797dfc…`](https://basescan.org/tx/0xc7797dfc8c751c15ad3bd62a30b1d342e53754b7164460b2f510dcf7ce489ad3) |
| 3 | MEMEFactory | `0xe61f403251677d4802e2fba13adbc3d7644bf218` | [`0x5f5df35f…`](https://basescan.org/tx/0x5f5df35ffe590c3a1b27278aec1d5e11144b6844b633661faf252f5572323067) |
| 4 | MEMEHelper | `0xe063652fee27ee0eb5a5bdd9e03cb98395b4aa28` | [`0x3fc13135…`](https://basescan.org/tx/0x3fc13135876d6f7bea637e8409572fb47b73312e940967a825fa6e3e076bff66) |
| 5 | ERC1967Proxy | `0xd1148f465a760186b596822860590970139d9691` | [`0x5f9f91d6…`](https://basescan.org/tx/0x5f9f91d6f1bd734b0045d94d3f798d5921161a4012eb7ab27d4f9a1cec5b5eb0) |
| 6 | MEMEFactory | `0xe61f403251677d4802e2fba13adbc3d7644bf218` | [`0x35dcd201…`](https://basescan.org/tx/0x35dcd201f288088ba2103fd76681b83e62e1c72b1a65dfc67794d2c7f845960a) |
| 7 | MEMEHelper | `0xe063652fee27ee0eb5a5bdd9e03cb98395b4aa28` | [`0x6f353ea6…`](https://basescan.org/tx/0x6f353ea6925c6d95f5124382f00ffd450039ffea92781f2250a854974fb00beb) |
| 8 | ERC1967Proxy | `0xa7de2a80d4e9d45272b0dcfd1db352001ed31438` | [`0x37a8581b…`](https://basescan.org/tx/0x37a8581b25edc2e27f12bbe3c6757b548010c704388ddf0f9adb6cc37a08f977) |
| 9 | ERC1967Proxy | `0xd1148f465a760186b596822860590970139d9691` | [`0x1c572944…`](https://basescan.org/tx/0x1c572944f3b6652d3d357d93518d4e4d003dd72c2d5a7a821349a1c43aec166a) |

### 2026-06-14 21:12　`run-1781442745114.json`

| # | 合约 | 地址 | 交易 |
|---|---|---|---|
| 1 | MemeVesting | `0x783cfce696c05da3fcdb51dd9340e84b690aeeea` | [`0x9f19af2f…`](https://basescan.org/tx/0x9f19af2f08390a393b0a8eb5d06b0f243dc2fb92de30e16ceb007bdab5539b03) |
| 2 | MemeCore | `0xca75d9ad93ec3038a00a101cc5d07055901481e1` | [`0x7f012b1b…`](https://basescan.org/tx/0x7f012b1b53f9f5d2051620bb4c39032ad0c8b4a4fca51c685031171137fce27c) |
| 3 | MemeFactory | `0xab67852e714745de1a22910aaeef8844564d1599` | [`0xacc6d529…`](https://basescan.org/tx/0xacc6d52940842580a5fbcd31d1ba8172c361c6490648b781584f6f56603a7652) |
| 4 | MemeHelper | `0x6d2a3a8335404834a31998d112852cf720a1d986` | [`0x68c4a7cd…`](https://basescan.org/tx/0x68c4a7cd63200399c67b29f366b9ab029468c5881bc32875019d7d6a6202f40c) |
| 5 | ERC1967Proxy | `0xad60714bb32f9870750a12ee061d0f5b3f19abd5` | [`0x291e2dff…`](https://basescan.org/tx/0x291e2dff1cac1dc5adb4e6a86a2468d408f1f429fc3b7a83367623059092b1a8) |
| 6 | MemeFactory | `0xab67852e714745de1a22910aaeef8844564d1599` | [`0xa250409b…`](https://basescan.org/tx/0xa250409b9ed00d4503172c3c81fbc7759489affc89329150a55fc2f3a692f725) |
| 7 | MemeHelper | `0x6d2a3a8335404834a31998d112852cf720a1d986` | [`0x5ec3d750…`](https://basescan.org/tx/0x5ec3d750c66d368f4c7086964b7bd9ca55c77d40244808179b16b95f21ac4bb3) |
| 8 | ERC1967Proxy | `0xbdb49d6c141ec77c1190d023f5e7b6553f35044e` | [`0xd1070911…`](https://basescan.org/tx/0xd10709110982703cf1fd5e7143fc01beac859fcfb6ce2fb722cf3544fcb95b23) |
| 9 | ERC1967Proxy | `0xad60714bb32f9870750a12ee061d0f5b3f19abd5` | [`0x6aa94b6c…`](https://basescan.org/tx/0x6aa94b6c23da5c91f085a99b6fd4ffb4d676d5a07a65a974bd78d4273fe23aa2) |

### 2026-06-15 10:37　`run-1781491024839.json`

| # | 合约 | 地址 | 交易 |
|---|---|---|---|
| 1 | MemeVesting | `0xf192eb40877549c82e8d9798e425f18b82097b7c` | [`0x9dbbe127…`](https://basescan.org/tx/0x9dbbe127f4a01ff8adb1a88d548e1bec64f0f9c646762142d6625e76cedc20de) |
| 2 | MemeCore | `0x93d346a1424a34568c721e04f527e93cafde9519` | [`0x698debc7…`](https://basescan.org/tx/0x698debc7a1aae59599a97336551287220217581695fc0e0c28b83b3b1648e97f) |
| 3 | MemeFactory | `0x7e8db7526d7fd6519bdcb374f97da698cf8b8a04` | [`0x0c88b2c7…`](https://basescan.org/tx/0x0c88b2c7737175c2b794cc048f9e4a633312ab77b733fe18215dfa45a9ebe7d9) |
| 4 | MemeHelper | `0x9d61cdea34373962f3627acad46651806cd597d0` | [`0x070ed8cc…`](https://basescan.org/tx/0x070ed8cc351ab7e82a8f3dca907433f928ad960c939fc10ac7a4f36f457e10f0) |
| 5 | ERC1967Proxy | `0xcd7974a718f9bf3077827076535dae52255617a2` | [`0x873d00ad…`](https://basescan.org/tx/0x873d00ad34b9d63cb029b88e64ba6e26c218f3cee9951cfd823a193ba018d27b) |
| 6 | MemeFactory | `0x7e8db7526d7fd6519bdcb374f97da698cf8b8a04` | [`0x15ef50c4…`](https://basescan.org/tx/0x15ef50c4c2a8feea491463608ce02fa7758a669b8586774d9960b498e1531eec) |
| 7 | MemeHelper | `0x9d61cdea34373962f3627acad46651806cd597d0` | [`0xbfefa0ff…`](https://basescan.org/tx/0xbfefa0ff78b135261ff322edd4fc8833c9d545e6e776ed276d7b69276d2c5ab4) |
| 8 | ERC1967Proxy | `0xb91775f2fa02607851e05de4cfc6317b722e4f53` | [`0xc531bf5a…`](https://basescan.org/tx/0xc531bf5a02855756cdc6b6e958e2340d8014cc2238a951e17eaaa89dcc909ce3) |
| 9 | ERC1967Proxy | `0xcd7974a718f9bf3077827076535dae52255617a2` | [`0x264c9687…`](https://basescan.org/tx/0x264c96871f0cd5ede4ad039383f51a8d8a3a38f3c786e3dac62b4a4c8993fb2f) |

**累计部署交易：32 笔（含 2026-12-24 Helper 替换与 Core 升级 5 笔）。**

### 2026-12-24　主网 Helper 替换与 Core UUPS 升级

#### Helper 替换

| # | 合约/函数 | 地址 | 交易 | 区块 |
|---|---|---|---|---|
| 1 | MemeHelper 部署 | `0x395f4fca2ca8e7c4bc3eb00b170e1a641ccaedd8` | [`0xa9217fbc…`](https://basescan.org/tx/0xa9217fbca26666e1eb8a6b5ee4ad03b82d9b3bc7f01e4cfe4bbb187ccf411f6a) | 74558662 |
| 2 | `helper.grantRole(CORE_ROLE, core)` | `0x395f4fca2ca8e7c4bc3eb00b170e1a641ccaedd8` | [`0xd300b675…`](https://basescan.org/tx/0xd300b6758dd430a7ffade750f1346a42040c71d28a4f399636651d4f3f653ff3) | 74558670 |
| 3 | `core.setHelper(newHelper)` | `0xcd7974a718f9bf3077827076535dae52255617a2` | [`0xcf67b8de…`](https://basescan.org/tx/0xcf67b8de5dc812f9bf1c7a45f4bac6277c45f855c37909872e39a83c938c5ed8) | 74558678 |

新 Helper 配置：

```text
MemeHelper          0x395F4fcA2cA8E7C4bc3eb00b170e1a641ccaEDd8
V2_ROUTER           0x4752ba5DBc23f44D87826276BF6Fd6b1C372aD24
WETH                0x4200000000000000000000000000000000000006
PAIR_INIT_CODE_HASH 0x96e8ac4277198ff8b6f785478aa9a39f403cb768dd02cbee326c3e7da348845f
```

#### Core 实现升级（UUPS）

| # | 合约/函数 | 地址 | 交易 | 区块 |
|---|---|---|---|---|
| 1 | 新 MemeCore 实现部署 | `0xf0021d9d51580dfa3994fcf013ca38d8720a87c4` | [`0xc40b0d1f…`](https://basescan.org/tx/0xc40b0d1fccc56fd48f3dc89d8dfacfa2063eeced395363578d80c8ce31804d4c) | 74565198 |
| 2 | `upgradeToAndCall(newImpl, "")` | `0xcd7974a718f9bf3077827076535dae52255617a2` | [`0x62540fc3…`](https://basescan.org/tx/0x62540fc3108b42c6b23980dc580764965169fc8e89a4a3caf0e0bd38a2a458c0) | 74565206 |

升级后：

```text
MemeCore proxy      0xCd7974a718F9BF3077827076535dAE52255617A2
MemeCoreImpl        0xF0021d9d51580dFA3994Fcf013ca38D8720A87c4
core.helper()       0x395F4fcA2cA8E7C4bc3eb00b170e1a641ccaEDd8
core.factory()      0x7E8db7526D7fd6519bDCB374f97Da698cF8b8a04
core.CHAIN_ID()     8453
```

本次主网变更共 5 笔交易；记录文件：

```text
deployments/base/helper-prod.json
broadcast/DeployNewHelper.s.sol/8453/run-latest.json
broadcast/Deploy.s.sol/8453/upgradeMemeCore-latest.json
```

## 归属证明（签名验证）

部署私钥持有者可从上述地址对任意消息签名，任何人都能验证签名确实由该地址产生。

```text
Message   : I am the deployer of 0xCd7974a718F9BF3077827076535dAE52255617A2 on Base mainnet (2026-06-12).
Signature : <待填入：使用部署私钥对该消息签名后的结果>
```

验证方式（任选其一）：

```bash
cast wallet verify \
  --address 0xf9234defe30c7801837185584d5c986045a9a6e6 \
  "I am the deployer of 0xCd7974a718F9BF3077827076535dAE52255617A2 on Base mainnet (2026-06-12)." \
  0x<signature>
```

或：打开 Basescan 任意一笔部署交易 → 复制上面的 Message 与 Signature → Etherscan Tools → **Verify Signature** → 输入部署地址，页面会直接显示 `Valid Signature`。

## 部署后状态

- 合约 owner 为上述部署地址，因此 `MemeCore` 的 UUPS 升级权限、费率等管理操作均归属该地址。
- 每次部署产生的交易、地址、时间戳均可在链上独立核验，不依赖本仓库的本地记录。

## 备注

- 本文件不含任何私钥或敏感信息；`.env` 与 `broadcast/` 已在 `.gitignore` 中排除。
- 部署地址的私钥不在仓库、不在文档、不在任何截图内。