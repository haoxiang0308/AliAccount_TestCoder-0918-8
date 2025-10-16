// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    // Simple state variables for demonstration
    mapping(address => uint256) public balances;
    mapping(address => mapping(address => uint256)) public allowances;
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // Function that triggers Transfer event
    function transfer(address to, uint256 value) external {
        require(balances[msg.sender] >= value, "Insufficient balance");
        
        balances[msg.sender] -= value;
        balances[to] += value;
        
        // Trigger the Transfer event
        emit Transfer(msg.sender, to, value);
    }
    
    // Function that triggers Approval event
    function approve(address spender, uint256 value) external {
        allowances[msg.sender][spender] = value;
        
        // Trigger the Approval event
        emit Approval(msg.sender, spender, value);
    }
    
    // Function that triggers LogMessage event
    function logMessage(string memory message) external {
        // Trigger the LogMessage event with current timestamp
        emit LogMessage(message, block.timestamp);
    }
    
    // Function to deposit funds and trigger multiple events
    function deposit(uint256 amount) external payable {
        require(amount == msg.value, "Amount mismatch");
        
        balances[msg.sender] += amount;
        
        // Trigger multiple events
        emit Transfer(address(0), msg.sender, amount);
        emit LogMessage("Deposit successful", block.timestamp);
    }
}