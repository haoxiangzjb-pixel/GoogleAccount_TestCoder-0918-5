// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewUser(address indexed user, string name);

    // 存储一些状态变量
    mapping(address => uint256) public balances;
    mapping(address => bool) public registeredUsers;

    constructor() {
        balances[msg.sender] = 1000;
    }

    // 触发Transfer事件的函数
    function sendTokens(address _to, uint256 _amount) external {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _amount);
    }

    // 触发LogMessage事件的函数
    function logAction(string memory _message) external {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }

    // 触发NewUser事件的函数
    function registerUser(string memory _name) external {
        require(!registeredUsers[msg.sender], "User already registered");
        
        registeredUsers[msg.sender] = true;
        
        // 触发NewUser事件
        emit NewUser(msg.sender, _name);
    }

    // 一个函数演示多个事件的触发
    function complexAction(address _to, uint256 _amount, string memory _message) external {
        // 触发Transfer事件
        if (_amount > 0) {
            require(balances[msg.sender] >= _amount, "Insufficient balance");
            balances[msg.sender] -= _amount;
            balances[_to] += _amount;
            emit Transfer(msg.sender, _to, _amount);
        }

        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }
}