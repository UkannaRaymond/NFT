// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import {Script} from "forge-std/Script.sol";
import {OdogwuNft} from "src/OdogwuNFT.sol";

contract DeployOdogwuNft is Script {
    function run() external returns (OdogwuNft) {
        vm.startBroadcast();
        OdogwuNft odogwuNft = new OdogwuNft();
        vm.stopBroadcast();

        return odogwuNft;
    }
}
