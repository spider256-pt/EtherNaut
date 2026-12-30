//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {Dex} from "../src/Dex.sol";

contract DeployDex is Script {
    address owner = makeAddr("owner");

    function run() external returns (Dex dex) {
        vm.startPrank(owner);
        dex = new Dex();
        vm.stopPrank();

        return dex;
    }
}
