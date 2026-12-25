// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {console2 as console} from "forge-std/console2.sol";
import {MemeHelper} from "../src/MemeHelper.sol";
import {MemeCore} from "../src/MemeCore.sol";
import {Deployer} from "./Deployer.sol";
import {DeployConfig} from "./DeployConfig.s.sol";

/**
 * @title DeployNewHelper
 * @notice 只部署新的 MemeHelper，并在 Core 上切换 helper。
 *
 * 用法（Base 主网）：
 *   PROJECT_NAME=base/ ENVIRONMENT=prod PRIVATE_KEY=$ADMIN_KEY \
 *   forge script script/DeployNewHelper.s.sol --rpc-url $BASE_MAIN_RPC --broadcast --slow
 *
 * 前置条件：
 * - deploy-config/{chain}/{env}.json 已设置 MemeCore 为现有代理地址
 * - PairInitCodeHash 已按链填好（Base 主网 0x96e8ac...，Sepolia 0xd0d4c4...）
 * - PRIVATE_KEY 对应地址拥有 ADMIN_ROLE（用于 setHelper）
 */
contract DeployNewHelperScript is Deployer {
    DeployConfig public cfg;

    function setUp() public override {
        projectName = vm.envOr("PROJECT_NAME", string("base/"));
        environment = vm.envOr("ENVIRONMENT", string("prod"));
        super.setUp();

        string memory path = string.concat(
            vm.projectRoot(),
            "/deploy-config/",
            projectName,
            environment,
            ".json"
        );
        cfg = new DeployConfig(path);
    }

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);

        // 优先使用 deploy-config 的 MemeCore，否则允许用 MEME_CORE 环境变量指定
        address coreAddr = cfg.MemeCore();
        if (coreAddr == address(0)) {
            coreAddr = vm.envOr("MEME_CORE", address(0));
        }
        require(coreAddr != address(0), "MemeCore address required");
        require(cfg.PairInitCodeHash() != bytes32(0), "PairInitCodeHash required");

        console.log("Deployer:", deployer);
        console.log("Core:", coreAddr);
        console.log("Router:", cfg.Router());
        console.log("WETH:", cfg.WETH());

        vm.startBroadcast(deployerPrivateKey);

        // 1. 部署新 Helper（传入正确的 Pair init-code hash）
        MemeHelper helper = new MemeHelper(
            cfg.Admin(),
            cfg.Router(),
            cfg.WETH(),
            cfg.PairInitCodeHash()
        );

        // 2. 授权 Core 调用 addLiquidityV2
        helper.grantRole(helper.CORE_ROLE(), coreAddr);

        // 3. 在 Core 上切换 helper（需要 ADMIN_ROLE）
        MemeCore core = MemeCore(payable(coreAddr));
        core.setHelper(address(helper));

        vm.stopBroadcast();

        console.log("New MemeHelper:", address(helper));
        console.log("PairInitCodeHash:", vm.toString(cfg.PairInitCodeHash()));
        console.log("MemeCore.helper():", address(core.helper()));

        // 写入独立的 Helper 升级记录，避免与全量部署记录冲突
        string memory obj = "helperUpgrade";
        vm.serializeAddress(obj, "MemeHelper", address(helper));
        vm.serializeAddress(obj, "MemeCore", coreAddr);
        vm.serializeAddress(obj, "Router", cfg.Router());
        vm.serializeAddress(obj, "WETH", cfg.WETH());
        vm.serializeBytes32(obj, "PairInitCodeHash", cfg.PairInitCodeHash());
        vm.serializeUint(obj, "BlockNumber", block.number);
        string memory json = vm.serializeString(
            obj,
            "DeployedAt",
            vm.toString(block.timestamp)
        );

        string memory recordPath = string.concat(
            vm.projectRoot(),
            "/deployments/",
            deploymentContext,
            "/helper-",
            environment,
            ".json"
        );
        vm.writeJson(json, recordPath);
        console.log("Helper upgrade record:", recordPath);
    }
}
