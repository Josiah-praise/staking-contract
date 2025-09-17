// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {StakingContract} from "../src/StakingContract.sol";

contract StakingContractScript is Script {
    StakingContract public stakingContract;

    // Constructor parameters
    address constant STAKING_TOKEN = 0x86D74e5fD14C88fd9469410a6f75Ab5A5120AB83;
    uint256 constant INITIAL_APR = 1200; // 12% APR
    uint256 constant MIN_LOCK_DURATION = 604800; // 7 days (7 * 24 * 60 * 60 = 604800 seconds)
    uint256 constant APR_REDUCTION_PER_THOUSAND = 50; // 0.5% reduction per 1000 tokens
    uint256 constant EMERGENCY_WITHDRAW_PENALTY = 10; // 10%

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        // Deploy the staking contract
        stakingContract = new StakingContract(
            STAKING_TOKEN,
            INITIAL_APR,
            MIN_LOCK_DURATION,
            APR_REDUCTION_PER_THOUSAND,
            EMERGENCY_WITHDRAW_PENALTY
        );

        vm.stopBroadcast();
    }
}
