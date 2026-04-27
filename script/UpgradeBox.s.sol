// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {BoxV2} from "../src/BoxV2.sol";

contract UpgradeBox is Script {
    function run() external returns (address) {
        address mostRecentlyDeployed =
            DevOpsTools.get_most_recent_deployment("ERC1967Proxy", block.chainid);

        vm.startBroadcast();
        BoxV2 newImplementation = new BoxV2();
        BoxV1(mostRecentlyDeployed).upgradeToAndCall(address(newImplementation), "");
        vm.stopBroadcast();
        return mostRecentlyDeployed;
    }

    function upgradeBox(address proxyAddress, address newImplementation) public returns (address) {
        BoxV1(proxyAddress).upgradeToAndCall(newImplementation, "");
        return proxyAddress;
    }
}
