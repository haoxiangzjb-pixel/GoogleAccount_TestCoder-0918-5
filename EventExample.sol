// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录值的更改
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    
    // 定义一个事件，用于记录账户余额的更改
    event BalanceUpdated(address indexed account, uint256 balance);
    
    // 定义一个事件，用于记录转账
    event Transfer(address indexed from, address indexed to, uint256 value);
    
    uint256 private value;
    mapping(address => uint256) private balances;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        balances[msg.sender] = initialValue;
        emit BalanceUpdated(msg.sender, initialValue);
    }
    
    // 更改值的函数，会触发ValueChanged事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // 更新余额的函数，会触发BalanceUpdated事件
    function updateBalance(address account, uint256 amount) public {
        balances[account] = amount;
        emit BalanceUpdated(account, amount);
    }
    
    // 转账函数，会触发Transfer事件
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        emit Transfer(msg.sender, to, amount);
    }
    
    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
    
    // 获取账户余额
    function getBalance(address account) public view returns (uint256) {
        return balances[account];
    }
}