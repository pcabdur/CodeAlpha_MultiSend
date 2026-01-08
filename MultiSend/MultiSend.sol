// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiSend {
    function sendEther(address[] calldata recipients) public payable {
        require(recipients.length > 0, "No recipients");

        uint amountPerUser = msg.value / recipients.length;
        require(amountPerUser > 0, "Insufficient Ether");

        for (uint i = 0; i < recipients.length; i++) {
            payable(recipients[i]).transfer(amountPerUser);
        }
    }
}