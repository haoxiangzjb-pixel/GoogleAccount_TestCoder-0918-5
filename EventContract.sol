// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义一个事件，包含一些参数
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name, uint256 timestamp);
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 private value;
    mapping(address => uint256) public balances;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 函数用于修改值并触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 函数用于注册用户并触发事件
    function registerUser(string memory name) public {
        // 触发UserRegistered事件
        emit UserRegistered(msg.sender, name, block.timestamp);
    }

    // 函数用于转账并触发事件
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }

    // 函数用于存款并更新余额
    function deposit(uint256 amount) public {
        balances[msg.sender] += amount;
        emit Transfer(address(0), msg.sender, amount);
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}