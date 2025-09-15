// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

// ERC20을 기반으로, 소유권/일시정지/소각 기능을 조립해서 새로운 토큰을 만듭니다.
contract TestUSDT is ERC20, Ownable, ERC20Pausable, ERC20Burnable {
    // 컨트랙트 배포 시 토큰의 이름, 심볼을 정하고 소유자를 배포자로 설정합니다.
    constructor(address initialOwner)
    ERC20("Test USDT", "tUSDT")
    Ownable(initialOwner)
    {}

    // 소유자만 토큰을 새로 발행(mint)할 수 있는 함수
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    // 소유자만 토큰 전송을 일시 정지할 수 있는 함수
    function pause() public onlyOwner {
        _pause();
    }

    // 소유자만 일시 정지를 해제할 수 있는 함수
    function unpause() public onlyOwner {
        _unpause();
    }

    // ERC20Pausable을 사용하기 위해 내부 함수를 오버라이드해야 합니다.
    // 토큰 전송(mint, burn, transfer)이 일어나기 전에 항상 _beforeTokenTransfer 함수가 실행됩니다.
    function _update(address from, address to, uint256 value)
    internal
    override(ERC20, ERC20Pausable)
    {
        super._update(from, to, value);
    }
}