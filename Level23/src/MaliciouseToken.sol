//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import "openzeppelin-contracts-08/token/ERC20/ERC20.sol";

contract MaliciouseToken is ERC20 {
    constructor() ERC20("Maliciouse Toke", "MT") {}

    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }
}
