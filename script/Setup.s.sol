// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {BUSD} from "../src/BUSD.sol";
import {CCNFT} from "../src/CCNFT.sol";

contract SetupScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address busdAddress = vm.envAddress("BUSD_CONTRACT_ADDRESS");
        address ccnftAddress = vm.envAddress("CCNFT_CONTRACT_ADDRESS");
        address fundsCollector = vm.envAddress("FUNDS_COLLECTOR");
        address feesCollector = vm.envAddress("FEES_COLLECTOR");

        vm.startBroadcast(deployerPrivateKey);

        BUSD busd = BUSD(busdAddress);
        CCNFT ccnft = CCNFT(ccnftAddress);

        // Configurar CCNFT
        ccnft.setFundsToken(address(busd));
        console.log("Funds token set to:", address(busd));

        ccnft.setFundsCollector(fundsCollector);
        console.log("Funds collector set to:", fundsCollector);

        ccnft.setFeesCollector(feesCollector);
        console.log("Fees collector set to:", feesCollector);

        // Configurar valores por defecto
        ccnft.setCanBuy(true);
        ccnft.setCanTrade(true);
        ccnft.setCanClaim(true);
        ccnft.setMaxBatchCount(10);
        ccnft.setBuyFee(250); // 2.5%
        ccnft.setTradeFee(300); // 3%
        ccnft.setProfitToPay(500); // 5%
        ccnft.setMaxValueToRaise(1000000 * 10**18); // 1M tokens

        // Agregar valores válidos (ejemplo)
        ccnft.addValidValues(100 * 10**18);
        ccnft.addValidValues(200 * 10**18);
        ccnft.addValidValues(500 * 10**18);

        // Configurar baseURI para los metadatos de los NFTs
        string memory baseURI = "https://gateway.pinata.cloud/ipfs/bafybeibdbimihpoma6tyw4fjvge33ktqa6jgp7egzsij5vstacjdjyhrb4/";
        ccnft.setBaseURI(baseURI);
        console.log("Base URI set to:", baseURI);

        console.log("Setup completed!");

        vm.stopBroadcast();
    }
}

