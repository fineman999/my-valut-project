import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";
import { parseUnits } from "viem";

const DeployVaultModule = buildModule("DeployVaultModule", (m) => {
    // 배포자를 initialOwner로 지정합니다.
    const initialOwner = m.getAccount(0);

    // 1. "ERC20PresetMinterPauser" 대신 우리가 만든 "TestUSDT"를 배포합니다.
    // 생성자에 initialOwner를 전달합니다.
    const assetToken = m.contract("TestUSDT", [initialOwner]);

    // 2. MyVault 컨트랙트를 배포합니다.
    const myVault = m.contract("MyVault", [assetToken]);

    // 3. 배포 후, 배포자에게 테스트 토큰을 발행합니다.
    const mintAmount = parseUnits("1000000", 18);
    m.call(assetToken, "mint", [initialOwner, mintAmount]);

    return { assetToken, myVault };
});

export default DeployVaultModule;