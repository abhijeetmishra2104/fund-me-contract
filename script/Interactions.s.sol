//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";
contract FundFundMe is Script{
    uint256 constant SEND_VALUE = 0.01 ether;
    function run() external {
        address mostRecentDeployedFundMe = DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);
        fundFundMe(mostRecentDeployedFundMe);
    }
    function fundFundMe() public{
        vm.startBroadcast();
        FundMe(payable(mostRecentDeployedFundMe)).fund{value: SEND_VALUE};
        vm.stopBroadcast();
        console.log("Funded fundme with %s", SEND_VALUE);
    }
    
}

contract withdrawFundMe is Script {}