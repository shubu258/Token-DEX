// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {SwapToken} from "../src/swapToken.sol";
import "forge-std/console.sol";
import "openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";

interface IWETH9 {
    function deposit() external payable;
}

interface IUniswapV3Factory {
    function getPool(address tokenA, address tokenB, uint24 fee) external view returns (address pool);
}

contract CounterTest is Test {
    SwapToken public swap;

    address constant UNISWAP_V3_ROUTER = 0xE592427A0AEce92De3Edee1F18E0157C05861564;
    address constant UNISWAP_V3_QUOTER = 0xb27308f9F90D607463bb33eA1BeBb41C27CE5AB6;
    address constant WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
    address constant USDC = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;


    function setUp() public {
        string memory rpc = vm.envString("MAINNET_RPC_URL");
        vm.createSelectFork(rpc);

        swap = new SwapToken(UNISWAP_V3_ROUTER, UNISWAP_V3_QUOTER, address(this));
    }

    function test_get_amount_out() public { 
    uint24 fee = 3000;
    uint256 amountIn = 1 ether;

    uint256 amountOut = swap.getAmountOut(WETH, USDC, fee, amountIn);

    emit log_named_uint("WETH->USDC amountOut", amountOut);
    }

    function test_get_amount_in() public {
        uint24 fee = 3000;
        uint256 amountOut = 1 ether;

        uint256 amountIn = swap.getAmountIn(WETH, USDC, fee, amountOut);

        console.log("amountIn", amountIn);
    }

    function test_swap() public {
        uint24 fee = 3000;
        uint256 amountIn = 1 ether;

        // Fund this test contract with ETH and wrap to WETH so we can swap
        vm.deal(address(this), amountIn);

        // Minimal IWETH interface for deposit
       // IWETH9 { function deposit() external payable; }

        IWETH9(WETH).deposit{value: amountIn}();

    // Approve the SwapToken contract to spend our WETH
    IERC20(WETH).approve(address(swap), amountIn);

    // Diagnostics: check balances and allowances
    uint256 tmp = IERC20(WETH).balanceOf(address(this));
    emit log_named_uint("WETH balance (this)", tmp);

    // Check Uniswap pool existence for this fee
    address FACTORY = 0x1F98431c8aD98523631AE4a59f267346ea31F984;
    address pool = IUniswapV3Factory(FACTORY).getPool(WETH, USDC, fee);
    emit log_named_address("pool", pool);
    assembly { tmp := extcodesize(pool) }
    emit log_named_uint("pool extcodesize", tmp);

        // Use a valid deadline (now + buffer)
        uint256 deadline = block.timestamp + 300;

        uint256 swapAmount = swap.swapTokens(WETH, USDC, fee, address(this), deadline, amountIn, 0, 0);

        emit log_named_uint("swap amount", swapAmount);
    }

}
