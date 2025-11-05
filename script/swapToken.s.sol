// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {SwapToken} from "../src/swapToken.sol";

contract DeploySwapToken is Script {
    SwapToken public swap;

    function setUp() public {}

    function run() public {
        // minimal script left empty so it compiles; deploy logic can be added when needed
    }
}
