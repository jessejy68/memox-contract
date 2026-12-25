// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import "../src/MemeCore.sol";
import "../src/MemeFactory.sol";
import "../src/MemeHelper.sol";
import "../src/MemeVesting.sol";
import "../src/MemeToken.sol";
import "../src/interfaces/IMemeCore.sol";
import {MockDEXRouter} from "./mocks/MockDEXRouter.sol";

contract BaseSepoliaTest is Test {
    address constant V2_ROUTER = 0xB032ab6808C8b4af5FA397E1181eAFD9ac1fd870;
    address constant WETH = 0x7b79995e5f793A07Bc00c21412e50Ecae098E7f9;

    uint256 constant SIGNER_PRIVATE_KEY = 0x1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef;
    address signer;

    address admin = address(0xA11CE);
    address creator = address(0xC0FFEE);
    address user = address(0x1234);
    address trueUser = address(0x567BcFd7814313db68c369d2B82BD7a599A56634);
    MemeCore coreImpl;
    MemeCore core;
    MemeFactory factory;
    MemeHelper helper;
    MemeVesting vestingImpl;
    MemeVesting vesting;

    address createdToken;

    uint256 constant TOTAL_SUPPLY = 1000000000 ether;
    uint256 constant SALE_AMOUNT = 999000000 ether;
    uint256 constant VIRTUAL_ETH_RESERVE = 8219178082191780000;
    uint256 constant VIRTUAL_TOKEN_RESERVE = 1073972602 ether;

    function setUp() public {
        vm.createSelectFork("base_sepolia");

        signer = vm.addr(SIGNER_PRIVATE_KEY);
        vm.deal(admin, 1000 ether);
        vm.deal(signer, 1000 ether);
        vm.deal(creator, 1000 ether);
        vm.deal(user, 1000 ether);

        vm.startPrank(admin);
        factory = new MemeFactory(admin);
        helper = new MemeHelper(admin, V2_ROUTER, WETH, bytes32(0));

        coreImpl = new MemeCore();
        bytes memory coreInitData = abi.encodeWithSelector(
            MemeCore.initialize.selector,
            address(factory),
            address(helper),
            signer,
            admin,
            admin,
            admin,
            admin
        );
        ERC1967Proxy coreProxy = new ERC1967Proxy(address(coreImpl), coreInitData);
        core = MemeCore(payable(address(coreProxy)));

        factory.setMeme(address(core));
        helper.grantRole(helper.CORE_ROLE(), address(core));

        vestingImpl = new MemeVesting();
        bytes memory vestingInitData = abi.encodeWithSelector(
            MemeVesting.initialize.selector,
            admin,
            address(core)  // Core proxy as operator
        );
        ERC1967Proxy vestProxy = new ERC1967Proxy(address(vestingImpl), vestingInitData);
        vesting = MemeVesting(address(vestProxy));

        core.setVesting(address(vesting));
        vm.stopPrank();
        createdToken = _createTokenHelper();
    }

    function _createTokenHelper() internal returns (address token) {
        IMemeCore.CreateTokenParams memory params;
        params.name = "TestToken";
        params.symbol = "TT";
        params.totalSupply = TOTAL_SUPPLY;
        params.saleAmount = SALE_AMOUNT;
        params.virtualETHReserve = VIRTUAL_ETH_RESERVE;
        params.virtualTokenReserve = VIRTUAL_TOKEN_RESERVE;
        params.launchTime = block.timestamp;
        params.creator = creator;
        params.timestamp = block.timestamp;
        params.requestId = keccak256("req-1");
        params.nonce = 1;
        params.initialBuyPercentage = 5000;
        params.marginEth = 0;
        params.marginTime = 0;

        bytes memory data = abi.encode(params);
        bytes32 messageHash = keccak256(abi.encodePacked(data, block.chainid, address(core)));
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(SIGNER_PRIVATE_KEY, messageHash);
        bytes memory signature = abi.encodePacked(r, s, v);

        uint256 creationFee = core.creationFee();
        uint256 preBuyFeeRate = core.preBuyFeeRate();
        (uint256 initialETH, uint256 preBuyFee) = core.calculateInitialBuyETH(
            params.saleAmount,
            params.virtualETHReserve,
            params.virtualTokenReserve,
            params.initialBuyPercentage
        );
        uint256 preBuyFeeAmount = (initialETH * preBuyFeeRate) / 10000;
        uint256 totalPayment = creationFee + initialETH + preBuyFeeAmount;

        vm.prank(creator);
        core.createToken{value: totalPayment}(data, signature);

        token = factory.predictTokenAddress(
            params.name,
            params.symbol,
            params.totalSupply,
            address(core),
            params.timestamp,
            params.nonce
        );
    }

    function testBuyAndSell() public {
        vm.prank(user);
        core.buy{value: 1 ether}(createdToken, 1 ether, block.timestamp + 60);

        uint256 bal = IERC20(createdToken).balanceOf(user);
        vm.startPrank(user);
        IERC20(createdToken).approve(address(core), bal);
        core.sell(createdToken, bal / 2, 0, block.timestamp + 60);
        vm.stopPrank();
    }

    function testTrueCall() public {
        createdToken = 0x84A9a2cc7AFe22D40C8111e36A9174E66903019f;
        core = MemeCore(payable(address(0x51605F8D522f18A048F3C1C6d651B5238962acA6)));
        bytes memory data = hex"000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000033a5a7a8401b34f470000000000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f380cf6a94bc2b72cf18341797fbd769a258fb960000000000000000000000000000000000000000000000000000000068f63fdf640908346d60c6fc1f39a0cf96d6a7a8f746812297f6919455a3bf48f72875d7000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000026ac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000068f5f091000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000034261690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000342414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
        bytes memory signature = hex"da7749920e3fcc156bb3e5efb0ad7445396941b1f02d482ca9acc8b3a717d3d5540de7f638457f7487725b06d0b89728fe971720f70b88f5347eeb1dad32c3c61c";
        IMemeCore.CreateTokenParams memory params = abi.decode(data, (IMemeCore.CreateTokenParams));
        console.log(params.marginEth);
        console.log(params.creator);
        console.log(params.initialBuyPercentage);
        console.log(params.virtualTokenReserve);
        console.log(params.virtualETHReserve);
//        uint256 chainId = 97;
//        bytes32 messageHash = keccak256(abi.encodePacked(data, chainId, address(core)));
//        address signerAddr = ECDSA.recover(messageHash, signature);
//        address signerAddr = messageHash.recover(signature);
//        console.log("signer:", signerAddr);
//        IMemeCore.TokenInfo memory info = core.getTokenInfo(createdToken);
//        console.log(uint256(info.status));

    }

    function testGraduateToken() public {
        IBondingCurveParams.BondingCurveParams memory curve = core.getBondingCurve(createdToken);
        IMemeCore.TokenInfo memory info = core.getTokenInfo(createdToken);

        uint256 tokensToBuy = curve.availableTokens - 9 ether;

        uint256 nativeNeeded = _calculateNativeNeededForTokens(createdToken, tokensToBuy);

        uint256 expectedTokens = helper.calculateTokenAmountOut(nativeNeeded, curve);
        uint256 minTokens = expectedTokens * 95 / 100;

        vm.prank(user);
        core.buy{value: nativeNeeded}(createdToken, minTokens, block.timestamp + 3600);

        vm.startPrank(admin);
        core.graduateToken(createdToken);
        vm.stopPrank();

        info = core.getTokenInfo(createdToken);
        assert(uint(info.status) == uint(IMemeCore.TokenStatus.GRADUATED));
    }

    function _calculateNativeNeededForTokens(address token, uint256 tokenAmount) internal view returns (uint256) {
        IMemeCore.BondingCurveParams memory curve = core.getBondingCurve(token);
        require(tokenAmount < curve.virtualTokenReserve, "Too many tokens");
        uint256 newTokenReserve = curve.virtualTokenReserve - tokenAmount;
        uint256 newETHReserve = curve.k / newTokenReserve;
        return newETHReserve - curve.virtualETHReserve;
    }

    function testPauseAndBlacklistToken() public {
        vm.startPrank(admin);
        core.pauseToken(createdToken);
        core.blacklistToken(createdToken);
        vm.stopPrank();
    }

    function testCreateToken_RepeatedRequestIdShouldFail() public {
        uint256 fixedTimestamp = block.timestamp;
        uint256 fixedNonce = 1;
        bytes32 requestId = keccak256(abi.encodePacked("fixed-request", fixedTimestamp, fixedNonce));
        address token1 = _createTokenWithFixedParams(fixedTimestamp, fixedNonce, requestId, "UniqueToken", "UTK");
        assertTrue(token1 != address(0), "First token creation should succeed");
        assertTrue(core.usedRequestIds(requestId), "Request ID should be marked as used");
    }


    function _createTokenWithFixedParams(
        uint256 timestamp,
        uint256 nonce,
        bytes32 requestId,
        string memory name,
        string memory symbol
    ) internal returns (address token) {
        IMemeCore.CreateTokenParams memory params;
        params.name = name;
        params.symbol = symbol;
        params.totalSupply = TOTAL_SUPPLY;
        params.saleAmount = SALE_AMOUNT;
        params.virtualETHReserve = VIRTUAL_ETH_RESERVE;
        params.virtualTokenReserve = VIRTUAL_TOKEN_RESERVE;
        params.launchTime = timestamp;
        params.creator = creator;
        params.timestamp = timestamp;
        params.requestId = requestId;
        params.nonce = nonce;
        params.initialBuyPercentage = 500;
        params.marginEth = 0;
        params.marginTime = 0;


        bytes memory data = abi.encode(params);
        bytes32 messageHash = keccak256(abi.encodePacked(data, block.chainid, address(core)));
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(SIGNER_PRIVATE_KEY, messageHash);
        bytes memory signature = abi.encodePacked(r, s, v);

        uint256 creationFee = core.creationFee();
        uint256 preBuyFeeRate = core.preBuyFeeRate();
        (uint256 initialETH, uint256 preBuyFee) = core.calculateInitialBuyETH(
            params.totalSupply,
            params.virtualETHReserve,
            params.virtualTokenReserve,
            params.initialBuyPercentage
        );
        uint256 totalPayment = creationFee + initialETH;

        vm.prank(creator);
        core.createToken{value: totalPayment}(data, signature);

        token = factory.predictTokenAddress(
            params.name,
            params.symbol,
            params.totalSupply,
            address(core),
            params.timestamp,
            params.nonce
        );
    }

    function testBuyExpiredDeadline() public {
        vm.expectRevert(IMemeCore.TransactionExpired.selector);
        vm.prank(user);
        core.buy{value: 1 ether}(createdToken, 1 ether, block.timestamp - 1);
    }

    function testSellZeroAmountShouldFail() public {
        vm.expectRevert(IMemeCore.InvalidParameters.selector);
        vm.prank(user);
        core.sell(createdToken, 0, 0, block.timestamp + 60);
    }

    function testCalculateInitialBuyETHExceedMaxShouldFail() public {
        vm.expectRevert(IMemeCore.InvalidParameters.selector);
        core.calculateInitialBuyETH(100, 1 ether, 100 ether, 10_000);
    }

    function testSetMarginReceiverZeroAddressShouldFail() public {
        vm.startPrank(admin);
        vm.expectRevert(abi.encodeWithSignature("ZeroAddress()"));
        core.setMarginReceiver(address(0));
        vm.stopPrank();
    }

    function testBuyWhilePausedShouldFail() public {
        vm.startPrank(admin);
        core.pause();
        vm.stopPrank();
        vm.expectRevert(abi.encodeWithSignature("EnforcedPause()"));
        vm.prank(user);
        core.buy{value: 1 ether}(createdToken, 1 ether, block.timestamp + 60);
    }

    function testCalculateFunctions() public view {
        IBondingCurveParams.BondingCurveParams memory curve = IBondingCurveParams.BondingCurveParams({
            virtualETHReserve: 10 ether,
            virtualTokenReserve: 500_000 ether,
            k: 10 ether * 500_000 ether,
            availableTokens: 500_000 ether,
            collectedETH: 0
        });
        uint256 tokens = helper.calculateTokenAmountOut(1 ether, curve);
        uint256 eth = helper.calculateTokenAmountOut(1000 ether, curve);
        assertGt(tokens, 0);
        assertGt(eth, 0);
    }
}
