// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title HelloAnout — first contract on Circle Arc testnet
/// @author anout (Phi Phuc Nguyen)
/// @notice Stores a greeting message, tracks how many times it was updated,
///         and remembers the deployer as owner. Emits Greeted on every update.
contract HelloAnout {
    string  public message;
    address public immutable owner;
    uint256 public greetCount;

    /// @notice Emitted whenever greet() is called successfully
    /// @param from        The msg.sender who called greet
    /// @param newMessage  The greeting just stored
    /// @param count       greetCount AFTER this call (1-indexed)
    event Greeted(address indexed from, string newMessage, uint256 count);

    constructor() {
        owner   = msg.sender;
        message = "Hello, Arc! - anout";
    }

    /// @notice Update the greeting and bump the counter
    function greet(string calldata newMessage) external {
        message = newMessage;
        unchecked { greetCount += 1; }
        emit Greeted(msg.sender, newMessage, greetCount);
    }
}
