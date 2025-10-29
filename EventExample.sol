// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed author, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name, uint256 timestamp);
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 private value;
    mapping(address => uint256) public balances;

    constructor() {
        value = 0;
    }

    // 触发ValueChanged事件的函数
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        
        // 触发事件
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory _name) public {
        // 触发事件
        emit UserRegistered(msg.sender, _name, block.timestamp);
    }

    // 触发Transfer事件的函数
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 函数用于增加余额（用于测试转账功能）
    function deposit(uint256 _amount) public {
        balances[msg.sender] += _amount;
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}