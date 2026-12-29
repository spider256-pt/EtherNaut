//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {Dex} from "../src/Dex.sol";
import {SwappableToken} from "../src/Dex.sol";
import {DeployDex} from "../script/DeployDex.s.sol";

contract TestDex is Test {
    Dex dex;
    DeployDex deployer;
    SwappableToken _token1;
    SwappableToken _token2;

    address owner = makeAddr("owner");
    address spider = makeAddr("spider");

    uint256 constant INITIAL_SUPPLY = 100;
    uint256 constant INITIAL_USER_SUPPLY = 10;

    function setUp() public {
        deployer = new DeployDex();

        dex = deployer.run();

        _token1 = new SwappableToken(address(dex), "swToken1", "sT1", INITIAL_SUPPLY);

        _token2 = new SwappableToken(address(dex), "swToken2", "sT2", INITIAL_SUPPLY);
    }
}
