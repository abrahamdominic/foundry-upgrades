// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {BoxV1} from "./BoxV1.sol";

contract BoxV2 is BoxV1 {
    function setNumber(uint256 _number) external {
        number = _number;
    }

    function version() external pure override returns (uint256) {
        return 2;
    }
}
