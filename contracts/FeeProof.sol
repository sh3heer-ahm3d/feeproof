// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title FeeProof - stores tamper-proof fingerprints (hashes) of fee receipts.
contract FeeProof {
    address public admin;
    mapping(bytes32 => uint256) public receiptTime;

    event ReceiptAdded(bytes32 indexed receiptHash, uint256 timestamp);

    constructor() {
        admin = msg.sender;
    }

    // Only the admin (bank/university) can add a receipt fingerprint
    function addReceipt(bytes32 receiptHash) external {
        require(msg.sender == admin, "Only admin");
        require(receiptTime[receiptHash] == 0, "Already added");
        receiptTime[receiptHash] = block.timestamp;
        emit ReceiptAdded(receiptHash, block.timestamp);
    }

    // Anyone can check if a receipt fingerprint exists
    function verify(bytes32 receiptHash) external view returns (bool, uint256) {
        uint256 t = receiptTime[receiptHash];
        return (t != 0, t);
    }
}
