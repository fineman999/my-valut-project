// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";

// OpenZeppelin의 ERC4626 표준을 상속받아 간단하게 금고를 만듭니다.
contract MyVault is ERC4626 {
    // 컨트랙트를 배포할 때, 어떤 토큰을 예치받을지(_asset) 주소를 받습니다.
    constructor(ERC20 _asset)
        // ERC4626의 생성자를 호출합니다.
    ERC4626(
    _asset, // 예치받을 자산 토큰 (예: USDT)
    "My Vault Token", // 금고에 예치했다는 증표 토큰의 이름
    "MVT" // 증표 토큰의 심볼
    )
    {}
}