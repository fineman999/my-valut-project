// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";

contract MyVault is ERC4626 {
    constructor(ERC20 _asset)
    ERC20("My Vault Token", "MVT") // 1. ERC20 생성자에 이름과 심볼을 전달합니다.
    ERC4626(_asset)                // 2. ERC4626 생성자에 자산 주소를 전달합니다.
    {
        // 생성자 본문은 비워둡니다.
    }
}