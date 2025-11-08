// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console2} from "forge-std/Script.sol";

import {ERC20Mock} from "@openzeppelin/contracts/mocks/token/ERC20Mock.sol";

abstract contract CodeConstants {
    address public FOUNDRY_DEFAULT_SENDER =
        0x1804c8AB1F12E6bbf3894d4083f33e07309d1f38;

    uint256 public constant ETH_SEPOLIA_CHAIN_ID = 11155111;
    uint256 public constant ETH_MAINNET_CHAIN_ID = 1;

    uint256 public constant BASE_SEPOLIA_CHAIN_ID = 84532;
    uint256 public constant BASE_MAINNET_CHAIN_ID = 8453;

    uint256 public constant LISK_CHAIN_ID = 1135;

    uint256 public constant LOCAL_CHAIN_ID = 31337;
}

contract HelperConfig is CodeConstants, Script {
    error HelperConfig__InvalidChainId();

    struct NetworkConfig {
        address adminAddress;
    }

    // Local network state variables
    NetworkConfig public localNetworkConfig;
    mapping(uint256 chainId => NetworkConfig) public networkConfigs;

    constructor() {
        networkConfigs[BASE_SEPOLIA_CHAIN_ID] = getBaseSepoliaEthConfig();
        networkConfigs[BASE_MAINNET_CHAIN_ID] = getBaseMainnetEthConfig();
        networkConfigs[LISK_CHAIN_ID] = getLiskConfig();
    }

    function getConfig() public returns (NetworkConfig memory) {
        return getConfigByChainId(block.chainid);
    }

    function setConfig(
        uint256 chainId,
        NetworkConfig memory networkConfig
    ) public {
        networkConfigs[chainId] = networkConfig;
    }

    function getConfigByChainId(
        uint256 chainId
    ) public returns (NetworkConfig memory) {
        if (networkConfigs[chainId].adminAddress != address(0)) {
            return networkConfigs[chainId];
        } else if (chainId == LOCAL_CHAIN_ID) {
            return getOrCreateAnvilEthConfig();
        } else {
            revert HelperConfig__InvalidChainId();
        }
    }

    function getBaseMainnetEthConfig()
        public
        pure
        returns (NetworkConfig memory baseMainnetNetworkConfig)
    {
        baseMainnetNetworkConfig = NetworkConfig({
            adminAddress: 0x6d5e462107a5966eb3bf01fBb0f9f4BBdaC29b48
        });
    }

    function getBaseSepoliaEthConfig()
        public
        pure
        returns (NetworkConfig memory baseSepoliaNetworkConfig)
    {
        baseSepoliaNetworkConfig = NetworkConfig({
            adminAddress: 0x6d5e462107a5966eb3bf01fBb0f9f4BBdaC29b48
        });
    }

    function getLiskConfig()
        public
        pure
        returns (NetworkConfig memory liskNetworkConfig)
    {
        liskNetworkConfig = NetworkConfig({
            adminAddress: 0x6d5e462107a5966eb3bf01fBb0f9f4BBdaC29b48
        });
    }

    function getOrCreateAnvilEthConfig() public returns (NetworkConfig memory) {
        localNetworkConfig = NetworkConfig({
            adminAddress: FOUNDRY_DEFAULT_SENDER
        });
        vm.deal(localNetworkConfig.adminAddress, 100 ether);
        return localNetworkConfig;
    }
}
