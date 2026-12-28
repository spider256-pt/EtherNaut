//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {Denial} from "../src/Denial.sol";

contract DeployDenial is Script {
    function run() external returns (Denial denial) {
        vm.startBroadcast();
        denial = new Denial();
        vm.stopBroadcast();
        return denial;
    }
}
