// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";

contract VerifyScript is Script {
    function run() external {
        address busdAddress = vm.envAddress("BUSD_CONTRACT_ADDRESS");
        address ccnftAddress = vm.envAddress("CCNFT_CONTRACT_ADDRESS");

        console.log("To verify contracts, run:");
        console.log("forge verify-contract %s src/BUSD.sol:BUSD --chain-id 11155111 --etherscan-api-key $ETHERSCAN_API_KEY", busdAddress);
        console.log("forge verify-contract %s src/CCNFT.sol:CCNFT --chain-id 11155111 --etherscan-api-key $ETHERSCAN_API_KEY", ccnftAddress);
    }
}

