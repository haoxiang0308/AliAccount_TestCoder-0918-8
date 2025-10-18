// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;
    string public message;

    constructor(uint256 initialValue) {
        value = initialValue;
        message = "Contract initialized";
        emit ValueChanged(msg.sender, 0, initialValue);
        emit LogMessage(message, block.timestamp);
    }

    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    function transfer(address to, uint256 amount) public {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, amount);
    }

    function logMessage(string memory msg) public {
        message = msg;
        emit LogMessage(msg, block.timestamp);
    }
}