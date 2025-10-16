// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // Define events
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);

    uint public value;
    mapping(address => uint) public balances;

    constructor(uint _initialValue) {
        value = _initialValue;
        emit ValueChanged(msg.sender, 0, _initialValue);
    }

    // Function that triggers ValueChanged event
    function setValue(uint _newValue) external {
        uint oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // Function that triggers Transfer event
    function transfer(address _to, uint _value) external {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        emit Transfer(msg.sender, _to, _value);
    }

    // Function that triggers LogMessage event
    function logSomething(string memory _message) external {
        emit LogMessage(_message, block.timestamp);
    }

    // Function to add funds for testing transfers
    function addFunds() external payable {
        balances[msg.sender] += msg.value;
    }
}