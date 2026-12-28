//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Test, console} from "forge-std/Test.sol";
import {DeployDenial} from "../script/DeployDenial.s.sol";
import {Denial} from "../src/Denial.sol";
import {AttackDenail} from "../src/AttackDenial.sol";

contract TestDenial is Test {
    AttackDenail _attack;
    Denial denial;
    DeployDenial deployer;

    address public contract_owner;

    address owner = makeAddr("0xA9E");
    address spider = makeAddr("spider");

    function setUp() public {
        //deploy
        deployer = new DeployDenial();

        denial = deployer.run();
        _attack = new AttackDenail();

        vm.prank(spider);
        contract_owner = denial.owner();

        vm.deal(spider, 1e18);
        vm.deal(contract_owner, 1e18);
        vm.deal(address(_attack), 1e18);
        vm.deal(address(denial), 10e18);
    }

    function test_denialDeploy() public {
        console.log("address of denial: ", address(denial));
    }

    function test_owner() public {
        console.log("Contract owner: ", address(contract_owner));
        assertEq(address(contract_owner), owner);
    }

    function test_balance() public {
        uint256 balance_spider = spider.balance;
        uint256 balance_OfContract = address(denial).balance;
        uint256 balance_OfAttackContract = address(_attack).balance;
        uint256 balance_of_owner = contract_owner.balance;
        console.log(balance_spider);
        console.log(balance_OfContract);
        console.log(balance_OfAttackContract);
        console.log(balance_of_owner);
    }

    function test_withdraw() public {
        //Arrange
        uint256 balance_of_spider = spider.balance;

        uint256 balance_of_contract = address(denial).balance;
        //Act
        vm.startPrank(spider);
        denial.setWithdrawPartner(spider);
        address partner = denial.partner();

        denial.withdraw();
        uint256 balance_of_spider_after_partner_withdraw = spider.balance;
        uint256 balance_of_owner_after_partner_withdraw = address(contract_owner).balance;

        uint256 balance_of_contract_after_partner_withdraw = address(denial).balance;
        vm.stopPrank();

        vm.startPrank(address(contract_owner));
        denial.withdraw();

        uint256 balance_of_spider_after_owner_withdraw = spider.balance;
        uint256 balance_of_owner_after_owner_withdraw = address(contract_owner).balance;
        uint256 balance_of_contract_after_owner_withdraw = address(denial).balance;
        vm.stopPrank();
        //Assert
        assertGt(balance_of_spider_after_owner_withdraw, balance_of_spider_after_partner_withdraw);
        assertGt(balance_of_owner_after_owner_withdraw, balance_of_owner_after_partner_withdraw);
        assertLt(balance_of_contract_after_owner_withdraw, balance_of_contract_after_partner_withdraw);
    }

    function test_withdrawDOSExploit() public {
        //Arrange
        uint256 balance_of_spider = spider.balance;

        uint256 balance_of_contract = address(denial).balance;
        //Act
        vm.startPrank(spider);
        denial.setWithdrawPartner(address(_attack));
        address partner = denial.partner();

        denial.withdraw();
        uint256 balance_of_spider_after_partner_withdraw = spider.balance;
        uint256 balance_of_owner_after_partner_withdraw = address(contract_owner).balance;

        uint256 balance_of_contract_after_partner_withdraw = address(denial).balance;
        vm.stopPrank();

        vm.startPrank(address(contract_owner));
        denial.withdraw();

        uint256 balance_of_spider_after_owner_withdraw = spider.balance;
        uint256 balance_of_owner_after_owner_withdraw = address(contract_owner).balance;
        uint256 balance_of_contract_after_owner_withdraw = address(denial).balance;
        vm.stopPrank();
    }
}
