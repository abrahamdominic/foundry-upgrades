// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {DeployBox} from "../script/DeployBox.s.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {BoxV2} from "../src/BoxV2.sol";

contract DeployAndUpgradeTest is Test {
    DeployBox public deployer;

    address public proxy;

    function setUp() public {
        deployer = new DeployBox();
        proxy = deployer.deployBox(address(this));
    }

    function testProxyStartsAsBoxV1() public {
        vm.expectRevert();
        BoxV2(proxy).setNumber(7);
    }

    function testUpgrades() public {
        BoxV2 box2 = new BoxV2();

        BoxV1(proxy).upgradeToAndCall(address(box2), "");
        address upgradedProxy = proxy;

        uint256 expectedValue = 2;
        assertEq(expectedValue, BoxV2(upgradedProxy).version());
        assertEq(BoxV1(upgradedProxy).owner(), address(this));

        BoxV2(upgradedProxy).setNumber(7);
        assertEq(7, BoxV2(upgradedProxy).getNumber());
    }
}
