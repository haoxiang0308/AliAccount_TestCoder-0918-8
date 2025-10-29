// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event UserRegistered(address indexed user, string name);
    event Transfer(address indexed from, address indexed to, uint amount);

    uint public value;
    mapping(address => uint) public balances;

    constructor() {
        value = 0;
    }

    // 触发ValueChanged事件的函数
    function setValue(uint _newValue) public {
        uint oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory _name) public {
        emit UserRegistered(msg.sender, _name);
    }

    // 触发Transfer事件的函数
    function transfer(address _to, uint _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        emit Transfer(msg.sender, _to, _amount);
    }

    // 为转账函数提供资金
    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }
}