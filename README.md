# 🎨 Proyecto CCNFT - Colección de NFTs en Sepolia

Proyecto final de blockchain implementando un sistema de NFTs con funcionalidades de compra, venta y reclamación usando Foundry y Solidity.

## 📋 Descripción

Este proyecto implementa un contrato NFT (CCNFT) que permite:
- **Compra de NFTs** con diferentes valores predefinidos
- **Venta de NFTs** entre usuarios
- **Reclamación de NFTs** con profit
- Gestión de tarifas y fondos colectores
- Metadatos almacenados en IPFS

## 🚀 Contratos Desplegados

### Sepolia Testnet

- **BUSD (ERC20)**: `0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1`
  - [Ver en Etherscan](https://sepolia.etherscan.io/address/0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1)

- **CCNFT (ERC721)**: `0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df`
  - [Ver en Etherscan](https://sepolia.etherscan.io/address/0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df)

## 🛠️ Tecnologías

- **Foundry** - Framework de desarrollo para Ethereum
- **Solidity** ^0.8.19
- **OpenZeppelin Contracts** v4.5.0
- **IPFS** - Para almacenamiento de metadatos

## 📦 Instalación

### Requisitos Previos

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Node.js (opcional)

### Configuración

1. **Clonar el repositorio:**
```bash
git clone <tu-repositorio>
cd Consignas-ProyectoFinal
```

2. **Instalar dependencias:**
```bash
forge install
```

3. **Configurar variables de entorno:**
Copia `.env.example` a `.env` y completa las variables:
```env
SEPOLIA_RPC_URL=tu_rpc_url
ETHERSCAN_API_KEY=tu_api_key
PRIVATE_KEY=tu_private_key
BUSD_CONTRACT_ADDRESS=0x0303992d6375f0EEf1D92Fd51C2D56bC7470b1E1
CCNFT_CONTRACT_ADDRESS=0x1eE143F7bDD516B4cA39FB52a2c7B28E0D3BD8df
FUNDS_COLLECTOR=tu_direccion
FEES_COLLECTOR=tu_direccion
```

## 🧪 Testing

Ejecutar todos los tests:
```bash
forge test
```

Ejecutar tests con verbosidad:
```bash
forge test -vvv
```

## 🔨 Compilación

```bash
forge build
```

## 📝 Scripts Disponibles

### Despliegue
```bash
forge script script/Deploy.s.sol:DeployScript --rpc-url sepolia --broadcast --verify
```

### Configuración
```bash
forge script script/SetupDirect.s.sol:SetupDirectScript --rpc-url sepolia --broadcast
```

### Compra de NFT
```bash
forge script script/BuyNFT.s.sol:BuyNFTScript --rpc-url sepolia --broadcast
```

## 📚 Estructura del Proyecto

```
Consignas-ProyectoFinal/
├── src/
│   ├── BUSD.sol          # Contrato ERC20 para tokens de pago
│   └── CCNFT.sol         # Contrato principal NFT
├── test/
│   └── CCNFT.t.sol       # Tests del contrato CCNFT
├── script/
│   ├── Deploy.s.sol      # Script de despliegue
│   ├── SetupDirect.s.sol # Script de configuración
│   └── BuyNFT.s.sol      # Script para comprar NFTs
├── lib/                  # Dependencias (OpenZeppelin)
├── foundry.toml          # Configuración de Foundry
├── Makefile              # Comandos automatizados
└── README.md             # Este archivo
```

## 🎯 Funcionalidades Principales

### Compra de NFTs (`buy`)
- Permite comprar NFTs con valores predefinidos (100, 200, 500 tokens)
- Aplica tarifa de compra (2.5%)
- Valida límites de batch y valores máximos

### Venta de NFTs (`putOnSale` / `trade`)
- Poner NFTs en venta con precio personalizado
- Compra de NFTs de otros usuarios
- Aplica tarifa de transacción (3%)

### Reclamación (`claim`)
- Reclamar NFTs y recuperar su valor
- Aplica porcentaje de profit configurado (5%)

## 📊 Configuración Actual

- **Valores válidos para compra**: 100, 200, 500 tokens
- **Buy Fee**: 2.5%
- **Trade Fee**: 3%
- **Profit to Pay**: 5%
- **Max Batch Count**: 10 NFTs por transacción
- **Max Value to Raise**: 1,000,000 tokens
- **BaseURI**: IPFS con metadatos JSON

## 🔗 Enlaces Importantes

### Transacciones de Compra
- [Token ID 1](https://sepolia.etherscan.io/tx/0x0e557967d95e26cbf143ecc5617bc63907d1198bc7bce0249f5fdb7a193fecbb)
- [Token ID 2](https://sepolia.etherscan.io/tx/0xf482037b49fe61909f44bac51260fdee4b3d3999c44ea26dd215d98685eae93f)

### Token URIs (Metadatos)
- [Token 1 JSON](https://gateway.pinata.cloud/ipfs/bafybeibdbimihpoma6tyw4fjvge33ktqa6jgp7egzsij5vstacjdjyhrb4/1.json)
- [Token 2 JSON](https://gateway.pinata.cloud/ipfs/bafybeibdbimihpoma6tyw4fjvge33ktqa6jgp7egzsij5vstacjdjyhrb4/2.json)

## 📖 Documentación Adicional

- `CHECKLIST.md` - Lista de verificación del proyecto
- `RESUMEN_FINAL.md` - Resumen completo con enlaces y estado

## 👤 Autor

Proyecto desarrollado como parte del curso de blockchain.

## 📄 Licencia

MIT
