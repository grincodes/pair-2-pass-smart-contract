// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {HelperConfig} from "./HelperConfig.s.sol";
import {Pair2PassSBT} from "../src/Pair2Pass.sol";


contract DeployPair2Pass is Script {
    function run() external returns (Pair2PassSBT, HelperConfig) {
        HelperConfig helperConfig = new HelperConfig(); // This comes with our mocks!
        HelperConfig.NetworkConfig memory config = helperConfig.getConfig();

        vm.startBroadcast(config.adminAddress);
        Pair2PassSBT pair2passSbt = new Pair2PassSBT(config.adminAddress);
        vm.stopBroadcast();

        return (pair2passSbt, helperConfig);
    }
}
