// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {BUSD} from "../src/BUSD.sol";
import {CCNFT} from "../src/CCNFT.sol";

contract DeployScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        // Desplegar BUSD
        BUSD busd = new BUSD();
        console.log("BUSD deployed at:", address(busd));

        // Desplegar CCNFT
        CCNFT ccnft = new CCNFT();
        console.log("CCNFT deployed at:", address(ccnft));

        vm.stopBroadcast();
    }
}

