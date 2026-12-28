//SPDX-License-Identifier: MIT

import {Test, console} from "forge-std/Test.sol";
import {Shop} from "../src/Shop.sol";
import {Buyer} from "../src/Buyer.sol";

pragma solidity ^0.8.0;

contract TestShop is Test {
    Shop shop;
    Buyer buyer;

    address spider = makeAddr("spider");

    function setUp() public {
        buyer = new Buyer(shop);
    }

    function test_price() public {
        //Arrange

        //Act
        // uint256 initial_value_of_price = buyer.price();
        vm.startPrank(spider);
        buyer.attack();
        vm.stopPrank();
        uint256 price_value_after_price = buyer.price();

        // console.log(initial_value_of_price);
        console.log(price_value_after_price);
        //Assert
    }
}
