.PHONY: install build test deploy setup verify clean

# Instalar dependencias
install:
	forge install OpenZeppelin/openzeppelin-contracts@v4.5.0 --no-commit

# Compilar el proyecto
build:
	forge build

# Ejecutar tests
test:
	forge test

# Ejecutar tests con verbosidad
test-v:
	forge test -vvv

# Desplegar contratos en Sepolia
deploy-sepolia:
	forge script script/Deploy.s.sol:DeployScript --rpc-url sepolia --broadcast --verify -vvvv

# Configurar contratos desplegados
setup-sepolia:
	forge script script/Setup.s.sol:SetupScript --rpc-url sepolia --broadcast -vvvv

# Verificar contratos
verify:
	forge script script/Verify.s.sol:VerifyScript

# Limpiar archivos compilados
clean:
	forge clean

# Formatear código
fmt:
	forge fmt

# Análisis estático
snapshot:
	forge snapshot

# Verificar que el código compile sin errores
check:
	forge build --sizes

