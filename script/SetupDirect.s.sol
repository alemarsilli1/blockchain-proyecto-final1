// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {BUSD} from "../src/BUSD.sol";
import {CCNFT} from "../src/CCNFT.sol";

contract SetupDirectScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        // Direcciones desplegadas
        address busdAddress = 0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1;
        address ccnftAddress = 0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df;
        address fundsCollector = 0xEB22B384d748A61F95853E5EC74990996F950bFC;
        address feesCollector = 0xEB22B384d748A61F95853E5EC74990996F950bFC;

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

