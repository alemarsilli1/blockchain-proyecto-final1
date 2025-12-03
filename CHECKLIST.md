# ✅ Checklist del Proyecto Final - CCNFT

## Pasos Técnicos Completados ✅

- [x] **1. Inicialización de proyecto Foundry** - ✅ Completado
- [x] **2. Configuración foundry.toml y variables de entorno** - ✅ Completado
- [x] **3. Instalación de contratos OpenZeppelin v4.5.0** - ✅ Completado
- [x] **4. Desarrollo del contrato CCNFT** - ✅ Completado
- [x] **5. Desarrollo de tests y scripts de despliegue** - ✅ Completado
- [x] **6. Compilación del proyecto** - ✅ Completado
- [x] **7. Configuración de Makefile** - ✅ Completado
- [x] **8. Despliegue de contratos en Sepolia** - ✅ Completado
- [x] **9. Configuración del contrato CCNFT** - ✅ Completado (Setup ejecutado)

## Pasos Pendientes - Interacción y Documentación 📋

### 8. Importación de Tokens BUSD en MetaMask
- [x] Importar el token BUSD en MetaMask usando la dirección:
  - **Dirección**: `0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1`
  - **Símbolo**: BUSD
  - **Decimales**: 18
  - **Red**: Sepolia
  - ✅ **Completado** (si ya lo importaste)

### 9. Aprobación del contrato CCNFT
- [x] En el contrato BUSD (en Etherscan o Remix), llamar la función `approve`:
  - **spender**: `0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df` (dirección del contrato CCNFT)
  - **value**: `10000000000000000000000000` (10 millones de tokens con 18 decimales)
  - ✅ **Completado** (se hizo automáticamente en el script de compra)

### 10. Verificar funciones condicionantes (ya configuradas)
- [x] SetFeesCollector - ✅ Configurado
- [x] SetFundsCollector - ✅ Configurado  
- [x] setFundsToken - ✅ Configurado
- [x] setCanBuy - ✅ Configurado (true)
- [x] addValidValues - ✅ Configurado (100, 200, 500 tokens)
- [x] setMaxValueToRaise - ✅ Configurado
- [x] setBuyFee - ✅ Configurado
- [x] setBaseURI - ✅ Configurado

### 11. Ejecutar la función buy
- [x] Llamar la función `buy` en el contrato CCNFT:
  - **value**: Un valor válido (100, 200, o 500 tokens con 18 decimales)
    - Ejemplo: `100000000000000000000` para 100 tokens
  - **amount**: Cantidad de NFTs a comprar (máximo 10)
  - Ejemplo: `buy(100000000000000000000, 1)` para comprar 1 NFT de 100 tokens
  - ✅ **Completado** - Se compraron 2 NFTs (Token ID 1 y 2)

### 12. Documentación y Evidencias
- [ ] **Adjuntar enlace de Sepolia Etherscan** con:
  - Dirección del contrato CCNFT desplegado
  - Todas las interacciones realizadas (incluida la compra del NFT - buy)
  
- [ ] **Captura de pantalla** mostrando:
  - NFT "CCNFT" importado en MetaMask
  - Tokens ERC20 "BUSD" importados en MetaMask
  
- [ ] **Compartir enlace de GitHub** con el proyecto completo

## Información Importante 📝

### Direcciones Desplegadas:
- **BUSD**: `0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1`
- **CCNFT**: `0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df`

### Enlaces de Etherscan:
- **BUSD**: https://sepolia.etherscan.io/address/0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1
- **CCNFT**: https://sepolia.etherscan.io/address/0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df

### Configuración Actual:
- **Valores válidos para compra**: 100, 200, 500 tokens (con 18 decimales)
- **BaseURI**: `https://gateway.pinata.cloud/ipfs/bafybeibdbimihpoma6tyw4fjvge33ktqa6jgp7egzsij5vstacjdjyhrb4/`
- **Buy Fee**: 2.5%
- **Max Batch Count**: 10 NFTs por transacción
- **Max Value to Raise**: 1,000,000 tokens

