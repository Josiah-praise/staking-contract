// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {GovernanceToken} from "../src/ERC20.sol";

contract GovernanceTokenScript is Script {
    GovernanceToken public governanceToken;

    // Token deployment parameters
    address constant TREASURY_ADDRESS = 0xa5526DF9eB2016D3624B4DC36a91608797B5b6d5;
    uint256 constant INITIAL_SUPPLY = 100000 ether; // 100,000 tokens with 18 decimals

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        // Deploy the governance token
        governanceToken = new GovernanceToken(INITIAL_SUPPLY, TREASURY_ADDRESS);

        vm.stopBroadcast();
    }
}
