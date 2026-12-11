// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FundMe {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function fund() public payable {
        require(msg.value > 0, "Send some ETH");
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    function withdraw() public {
        require(msg.sender == owner, "Not owner");

        require(address(this).balance > 0, "No funds");

        (bool success, ) = payable(owner).call{value: address(this).balance}("");

        require(success, "Transfer failed");
    }
}
// payable(owner) → Owner ke address ko ETH receive karne ke capable banata hai.
// .call{value: balance}("") → Owner ko balance jitna ETH send karta hai.
// bool success → Check karta hai transfer successful hua ya nahi.
// "" → Koi extra function call nahi kar rahe, sirf ETH send kar rahe hain.

// Flow
// Example:
// - User A → 0.5 ETH donate karta hai.
// - User B → 0.3 ETH donate karta hai.
// - Contract mein total 0.8 ETH ho jata hai.
// - Owner withdraw() call karta hai.
// - Owner ke wallet mein 0.8 ETH transfer ho jata hai.
// Yani withdraw() contract se collected ETH nikalta hai.