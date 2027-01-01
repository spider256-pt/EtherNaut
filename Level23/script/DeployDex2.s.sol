//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {DexTwo} from "../src/Dex2.sol";

contract DeployDex2 is Script {
    address owner = makeAddr("owner");

    function run() external returns (DexTwo dex2) {
        vm.startPrank(owner);
        dex2 = new DexTwo();
        vm.stopPrank();
        return dex2;
    }
}
