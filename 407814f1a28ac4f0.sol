// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping to store balances for addresses
    mapping(address => uint256) private balances;
    
    // Function to set balance for an address
    function setBalance(address _addr, uint256 _balance) public {
        balances[_addr] = _balance;
    }
    
    // Function to get balance for an address
    function getBalance(address _addr) public view returns (uint256) {
        return balances[_addr];
    }
    
    // Function to increase balance
    function addBalance(address _addr, uint256 _amount) public {
        balances[_addr] += _amount;
    }
    
    // Function to decrease balance
    function subBalance(address _addr, uint256 _amount) public {
        require(balances[_addr] >= _amount, "Insufficient balance");
        balances[_addr] -= _amount;
    }
}