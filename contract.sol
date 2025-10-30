// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyContract {
    uint256 public myNumber;
    string public myString;
    address public owner;

    constructor(uint256 _myNumber, string memory _myString) {
        myNumber = _myNumber;
        myString = _myString;
        owner = msg.sender;
    }
}