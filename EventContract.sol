// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define an event that takes a string and an integer
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue, string message);

    // Define another event for logging transfers
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 private value;
    string private message;

    constructor(uint256 initialValue, string memory initialMessage) {
        value = initialValue;
        message = initialMessage;
        emit ValueChanged(msg.sender, 0, initialValue, initialMessage);
    }

    // Function to update the value and trigger the event
    function updateValue(uint256 newValue, string memory newMessage) public {
        uint256 oldValue = value;
        value = newValue;
        message = newMessage;
        
        // Trigger the event with the old value, new value and message
        emit ValueChanged(msg.sender, oldValue, newValue, newMessage);
    }

    // Function to perform a transfer and trigger the transfer event
    function performTransfer(address to, uint256 amount) public {
        require(to != address(0), "Invalid address");
        
        // In a real contract, you would transfer actual tokens/ether here
        // For this example, we just emit the event
        emit Transfer(msg.sender, to, amount);
    }

    // Function to get the current value
    function getValue() public view returns (uint256) {
        return value;
    }

    // Function to get the current message
    function getMessage() public view returns (string memory) {
        return message;
    }
}