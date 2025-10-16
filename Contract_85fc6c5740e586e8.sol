// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract_85fc6c5740e586e8 {
    // Define various types of events
    event ValueChanged(address indexed author, uint256 oldValue, uint256 newValue);
    event ItemCreated(uint256 indexed id, string name, address creator);
    event PaymentReceived(address indexed from, uint256 amount, string note);
    event StatusUpdated(string status, uint256 timestamp);
    
    // State variables
    uint256 public currentValue = 0;
    uint256 public itemCounter = 0;
    
    struct Item {
        uint256 id;
        string name;
        address creator;
    }
    
    mapping(uint256 => Item) public items;
    
    // Function that changes value and triggers ValueChanged event
    function setValue(uint256 newValue) external {
        uint256 oldValue = currentValue;
        currentValue = newValue;
        
        // Trigger ValueChanged event
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // Function that creates an item and triggers ItemCreated event
    function createItem(string memory name) external returns (uint256) {
        itemCounter++;
        items[itemCounter] = Item(itemCounter, name, msg.sender);
        
        // Trigger ItemCreated event
        emit ItemCreated(itemCounter, name, msg.sender);
        
        return itemCounter;
    }
    
    // Function that receives payment and triggers PaymentReceived event
    function receivePayment(string memory note) external payable {
        require(msg.value > 0, "Payment must be greater than 0");
        
        // Trigger PaymentReceived event
        emit PaymentReceived(msg.sender, msg.value, note);
    }
    
    // Function that updates status and triggers StatusUpdated event
    function updateStatus(string memory newStatus) external {
        emit StatusUpdated(newStatus, block.timestamp);
    }
    
    // Payable fallback function to receive ether
    receive() external payable {
        emit PaymentReceived(msg.sender, msg.value, "Direct payment to contract");
    }
}