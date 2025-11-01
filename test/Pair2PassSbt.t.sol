// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";

import {DeployPair2Pass} from "../../script/DeployPair2Pass.s.sol";
import {HelperConfig, CodeConstants} from "../../script/HelperConfig.s.sol";

import {Pair2PassSBT} from "../../src/Pair2Pass.sol";
import {console} from "forge-std/console.sol";


contract Pair2PassTest is Test, CodeConstants {
    Pair2PassSBT public pairPassSBT;
    HelperConfig public helperConfig;

    address public constant USER = address(1);
  

    function setUp() external {
        (pairPassSBT, helperConfig) = new DeployPair2Pass().run();

        vm.prank(pairPassSBT.owner());
        // set badge
        pairPassSBT.setBadgeUri("Genesis Badge","Qmbip7yVzpS63dC59xxUpWCEa1bsbPM3K9ewde13mK1PQ3");

        console.logAddress(address(pairPassSBT));
     
    }

    function testHello() public {
         
        assertEq(keccak256(abi.encodePacked("aa")),keccak256(abi.encodePacked("aa")));
    }

    function testMintNft() public {
       
         vm.prank(USER);
         pairPassSBT.mintNft("Genesis Badge");
        assert(pairPassSBT.balanceOf(USER) == 1);
      
    }
}
