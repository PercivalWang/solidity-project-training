// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract TipJar{
    address public owner;

    constructor(){
        owner =msg.sender;
    }

    function tip() public payable{
        require(msg.value > 0, "You must send a tip to use this function"); // Check if value is greater than 0)
    }

    function withdraw() public{
        uint256 contractBalance = address(this).balance;
        require(contractBalance >0, "There are no tips to withdraw");

        payable(owner).transfer(contractBalance);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}