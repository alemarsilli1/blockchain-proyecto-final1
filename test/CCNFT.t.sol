// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {BUSD} from "../src/BUSD.sol";
import {CCNFT} from "../src/CCNFT.sol";

// Definición del contrato de prueba CCNFTTest que hereda de Test. 
// Declaración de direcciones y dos instancias de contratos (BUSD y CCNFT).
contract CCNFTTest is Test {
    address deployer;
    address c1;
    address c2;
    address funds;
    address fees;
    BUSD busd;
    CCNFT ccnft;

// Ejecución antes de cada prueba. 
// Inicializar las direcciones y desplgar las instancias de BUSD y CCNFT.
    function setUp() public {
        deployer = address(this);
        c1 = address(0x1);
        c2 = address(0x2);
        funds = address(0x3);
        fees = address(0x4);
        
        busd = new BUSD();
        ccnft = new CCNFT();
    }

// Prueba de "setFundsCollector" del contrato CCNFT. 
// Llamar al método y despues verificar que el valor se haya establecido correctamente.
    function testSetFundsCollector() public {
        ccnft.setFundsCollector(funds);
        assertEq(ccnft.fundsCollector(), funds);
    }

// Prueba de "setFeesCollector" del contrato CCNFT
// Verificar que el valor se haya establecido correctamente.
    function testSetFeesCollector() public {
        ccnft.setFeesCollector(fees);
        assertEq(ccnft.feesCollector(), fees);
    }

// Prueba de "setProfitToPay" del contrato CCNFT
// Verificar que el valor se haya establecido correctamente.
    function testSetProfitToPay() public {
        uint32 profit = 500; // 5%
        ccnft.setProfitToPay(profit);
        assertEq(ccnft.profitToPay(), profit);
    }

// Prueba de "setCanBuy" primero estableciéndolo en true y verificando que se establezca correctamente.
// Despues establecerlo en false verificando nuevamente.
    function testSetCanBuy() public {
        ccnft.setCanBuy(true);
        assertTrue(ccnft.canBuy());
        
        ccnft.setCanBuy(false);
        assertFalse(ccnft.canBuy());
    }

// Prueba de método "setCanTrade". Similar a "testSetCanBuy".
    function testSetCanTrade() public {
        ccnft.setCanTrade(true);
        assertTrue(ccnft.canTrade());
        
        ccnft.setCanTrade(false);
        assertFalse(ccnft.canTrade());
    }

// Prueba de método "setCanClaim". Similar a "testSetCanBuy".
    function testSetCanClaim() public {
        ccnft.setCanClaim(true);
        assertTrue(ccnft.canClaim());
        
        ccnft.setCanClaim(false);
        assertFalse(ccnft.canClaim());
    }

// Prueba de "setMaxValueToRaise" con diferentes valores.
// Verifica que se establezcan correctamente.
    function testSetMaxValueToRaise() public {
        uint256 value1 = 1000 * 10**18;
        uint256 value2 = 5000 * 10**18;
        
        ccnft.setMaxValueToRaise(value1);
        assertEq(ccnft.maxValueToRaise(), value1);
        
        ccnft.setMaxValueToRaise(value2);
        assertEq(ccnft.maxValueToRaise(), value2);
    }

// Prueba de "addValidValues" añadiendo diferentes valores.
// Verificar que se hayan añadido correctamente.
    function testAddValidValues() public {
        uint256 value1 = 100 * 10**18;
        uint256 value2 = 200 * 10**18;
        
        ccnft.addValidValues(value1);
        assertTrue(ccnft.validValues(value1));
        
        ccnft.addValidValues(value2);
        assertTrue(ccnft.validValues(value2));
    }

// Prueba de "setMaxBatchCount".
// Verifica que el valor se haya establecido correctamente.
    function testSetMaxBatchCount() public {
        uint16 batchCount = 10;
        ccnft.setMaxBatchCount(batchCount);
        assertEq(ccnft.maxBatchCount(), batchCount);
    }

// Prueba de "setBuyFee".
// Verificar que el valor se haya establecido correctamente.
    function testSetBuyFee() public {
        uint16 fee = 250; // 2.5%
        ccnft.setBuyFee(fee);
        assertEq(ccnft.buyFee(), fee);
    }

// Prueba de "setTradeFee".
// Verificar que el valor se haya establecido correctamente.
    function testSetTradeFee() public {
        uint16 fee = 300; // 3%
        ccnft.setTradeFee(fee);
        assertEq(ccnft.tradeFee(), fee);
    }

// Prueba de que no se pueda comerciar cuando canTrade es false.
// Verificar que se lance un error esperado.
    function testCannotTradeWhenCanTradeIsFalse() public {
        ccnft.setCanTrade(false);
        
        vm.expectRevert("Trade is not enabled");
        ccnft.trade(1);
    }

// Prueba que no se pueda comerciar con un token que no existe, incluso si canTrade es true. 
// Verificar que se lance un error esperado.
    function testCannotTradeWhenTokenDoesNotExist() public {
        ccnft.setCanTrade(true);
        
        vm.expectRevert("Token does not exist");
        ccnft.trade(999);
    }

// Prueba de "setBaseURI" y "tokenURI".
// Verificar que el baseURI se establezca correctamente y que tokenURI retorne el formato correcto.
    function testSetBaseURIAndTokenURI() public {
        string memory baseURI = "https://gateway.pinata.cloud/ipfs/bafybeibdbimihpoma6tyw4fjvge33ktqa6jgp7egzsij5vstacjdjyhrb4/";
        
        ccnft.setBaseURI(baseURI);
        
        // Configurar todo lo necesario para poder comprar un NFT
        ccnft.setFundsToken(address(busd));
        ccnft.setFundsCollector(funds);
        ccnft.setFeesCollector(fees);
        ccnft.setCanBuy(true);
        ccnft.setMaxBatchCount(10);
        ccnft.setBuyFee(250);
        ccnft.setMaxValueToRaise(1000000 * 10**18);
        ccnft.addValidValues(100 * 10**18);
        
        // Transferir tokens a c1 y aprobar
        busd.transfer(c1, 1000 * 10**18);
        vm.prank(c1);
        busd.approve(address(ccnft), 1000 * 10**18);
        
        // Comprar un NFT desde c1
        vm.prank(c1);
        ccnft.buy(100 * 10**18, 1);
        
        // Verificar que tokenURI retorna el formato correcto
        string memory tokenURI1 = ccnft.tokenURI(1);
        string memory expectedURI = string(abi.encodePacked(baseURI, "1.json"));
        assertEq(tokenURI1, expectedURI);
    }
}
