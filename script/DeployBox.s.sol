// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

contract DeployBox is Script {
    function run() external returns (address) {
        vm.startBroadcast();
        address proxy = deployBox(msg.sender);
        vm.stopBroadcast();
        return proxy;
    }

    function deployBox(address initialOwner) public returns (address) {
        BoxV1 implementation = new BoxV1();
        ERC1967Proxy proxy = new ERC1967Proxy(
            address(implementation),
            abi.encodeCall(BoxV1.initialize, (initialOwner))
        );
        return address(proxy);
    }
}
