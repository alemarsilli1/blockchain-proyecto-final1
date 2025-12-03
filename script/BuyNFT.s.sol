// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {BUSD} from "../src/BUSD.sol";
import {CCNFT} from "../src/CCNFT.sol";

contract BuyNFTScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        // Direcciones de los contratos
        address busdAddress = 0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1;
        address ccnftAddress = 0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df;
        
        vm.startBroadcast(deployerPrivateKey);

        BUSD busd = BUSD(busdAddress);
        CCNFT ccnft = CCNFT(ccnftAddress);
        
        address buyer = vm.addr(deployerPrivateKey);
        console.log("Buyer address:", buyer);
        
        // Verificar balance de BUSD
        uint256 balance = busd.balanceOf(buyer);
        console.log("BUSD Balance:", balance);
        
        // Verificar allowance
        uint256 allowance = busd.allowance(buyer, ccnftAddress);
        console.log("Current Allowance:", allowance);
        
        // Si no hay suficiente allowance, aprobar
        uint256 amountToApprove = 10000000000000000000000000; // 10 millones
        if (allowance < amountToApprove) {
            console.log("Approving CCNFT contract...");
            busd.approve(ccnftAddress, amountToApprove);
            console.log("Approval completed!");
        }
        
        // Comprar un NFT de 100 tokens
        uint256 nftValue = 100 * 10**18; // 100 tokens
        uint256 amount = 1; // 1 NFT
        
        console.log("Buying NFT...");
        console.log("Value per NFT:", nftValue);
        console.log("Amount:", amount);
        
        // Calcular el costo total (valor + fee)
        uint256 buyFee = ccnft.buyFee();
        uint256 totalCost = nftValue * amount;
        uint256 fee = (totalCost * buyFee) / 10000;
        uint256 totalNeeded = totalCost + fee;
        
        console.log("Total cost (value + fee):", totalNeeded);
        
        // Verificar que tiene suficiente balance
        require(balance >= totalNeeded, "Insufficient BUSD balance");
        
        // Comprar el NFT
        ccnft.buy(nftValue, amount);
        
        // Obtener el total supply para saber qué Token ID se minteó
        uint256 totalSupply = ccnft.totalSupply();
        console.log("Total NFTs minted:", totalSupply);
        
        // El último token ID debería ser totalSupply
        uint256 tokenId = totalSupply;
        console.log("NFT purchased! Token ID:", tokenId);
        console.log("Owner of token:", ccnft.ownerOf(tokenId));
        
        // Verificar el tokenURI
        string memory tokenURI = ccnft.tokenURI(tokenId);
        console.log("Token URI:", tokenURI);

        vm.stopBroadcast();
    }
}

