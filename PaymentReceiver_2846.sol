// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentReceiver {
    address payable public owner;
    mapping(address => uint256) public balances;
    uint256 public totalReceived;

    event PaymentReceived(address indexed sender, uint256 amount);
    event FundsWithdrawn(address indexed receiver, uint256 amount);

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive payments
    function pay() public payable {
        require(msg.value > 0, "Payment must be greater than 0");
        
        balances[msg.sender] += msg.value;
        totalReceived += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Alternative payable function with different name
    function makePayment() public payable {
        require(msg.value > 0, "Payment must be greater than 0");
        
        balances[msg.sender] += msg.value;
        totalReceived += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Function for users to withdraw their own funds
    function withdrawOwnFunds() public {
        uint256 amount = balances[msg.sender];
        require(amount > 0, "No funds available to withdraw");
        
        balances[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
    }

    // Function for owner to withdraw contract funds
    function withdrawFunds() public {
        require(msg.sender == owner, "Only owner can withdraw funds");
        uint256 amount = address(this).balance;
        require(amount > 0, "No funds available to withdraw");
        
        owner.transfer(amount);
        emit FundsWithdrawn(owner, amount);
    }

    // Function to get contract balance
    function contractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Allow the contract to receive funds without calling a function
    receive() external payable {
        totalReceived += msg.value;
        emit PaymentReceived(msg.sender, msg.value);
    }

    fallback() external payable {
        totalReceived += msg.value;
        emit PaymentReceived(msg.sender, msg.value);
    }
}