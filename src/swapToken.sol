// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "v3-periphery/contracts/interfaces/ISwapRouter.sol";
import "v3-periphery/contracts/interfaces/IQuoter.sol";
import "openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";
import "openzeppelin-contracts/contracts/utils/Pausable.sol";
import "openzeppelin-contracts/contracts/access/Ownable.sol";

contract SwapToken is Pausable, Ownable {
    ISwapRouter public swapRouter;
    IQuoter public quoter;

    event SwapHappened(uint256 amountOut);
    error SwapFailed(uint256 reason);

    uint256 public constant TOTAL_FEE_BPS = 10_000;
    uint256 public constant FEE_FOR_SWAP = 20; //0.20 %  
    uint256 public constant REWARD_FEE = 10; // 0.1%


    constructor(address _router, address _quoter, address _owner) Ownable(_owner) {
        require(_owner != address(0));
        require(_router != address(0));
        require(_quoter != address(0));
        swapRouter = ISwapRouter(_router);
        quoter = IQuoter(_quoter);
    }

    /// @notice Quotes amountOut for a single-hop swap using the Uniswap V3 Quoter
    /// @param tokenIn token being sold
    /// @param tokenOut token being bought
    /// @param fee pool fee (e.g. 3000 for 0.3%)
    /// @param amountIn amount of tokenIn
    /// @return amountOut quoted amount of tokenOut
    function getAmountOut(
        address tokenIn,
        address tokenOut,
        uint24 fee,
        uint256 amountIn
    ) public returns (uint256 amountOut) {
        // Note: the Quoter's quoteExactInputSingle is not a view function in some versions,
        // so this function is non-view to allow the call.
        amountOut = quoter.quoteExactInputSingle(
            tokenIn,
            tokenOut,
            fee,
            amountIn,
            0
        );
        return amountOut;
    }


    function getAmountIn(
        address tokenIn,
        address tokenOut,
        uint24 fee,
        uint256 amountOut
    ) public returns (uint256 amountIn) {
        amountIn = quoter.quoteExactOutputSingle(
            tokenIn,
            tokenOut,
            fee,
            amountOut,
            0
        );
        return amountIn;
    }

    function swapTokens(
        address tokenIn,
        address tokenOut,
        uint24 fee,
        address recipient,
        uint256 deadline,
        uint256 amountIn,
        uint256 amountOutMinimum,
        uint160 sqrtPriceLimitX96
    ) public whenNotPaused returns (uint256 amountOut) {
        IERC20(tokenIn).transferFrom(msg.sender, address(this), amountIn);
        // approve will be set to the actual amount we swap after fee calculation
        uint256 feeAmount = (amountIn * FEE_FOR_SWAP) / TOTAL_FEE_BPS;
        uint256 amountAfterFee = amountIn - feeAmount;
        // pay owner fee using Ownable.owner()
        IERC20(tokenIn).transfer(owner(), feeAmount);

        // calculate reward from amount after fee, then net amount to swap
        uint256 rewardAmount = (amountAfterFee * REWARD_FEE) / TOTAL_FEE_BPS;
        uint256 amountToSwap = amountAfterFee - rewardAmount;

        // give reward to caller
        IERC20(tokenIn).transfer(msg.sender, rewardAmount);

        // approve only the amount we will actually swap (the net amount remaining)
        IERC20(tokenIn).approve(address(swapRouter), amountToSwap);

        amountOut = swapRouter.exactInputSingle(
            ISwapRouter.ExactInputSingleParams({
                tokenIn: tokenIn,
                tokenOut: tokenOut,
                fee: fee,
                recipient: recipient,
                deadline: deadline,
                amountIn: amountToSwap,
                amountOutMinimum: amountOutMinimum,
                sqrtPriceLimitX96: sqrtPriceLimitX96
            })
        );

        emit SwapHappened(amountOut);
        return amountOut;
    } 

    function pause() external onlyOwner{
        _pause();
    }

    function unpause() external onlyOwner{
        _unpause();
    }
}
