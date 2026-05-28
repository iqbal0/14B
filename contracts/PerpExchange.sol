// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract PerpExchange {
    address public owner;
    uint256 public totalLiquidity;
    
    struct Position {
        uint256 size;
        uint256 collateral;
        bool isLong;
        uint256 entryPrice;
    }
    
    mapping(address => Position) public positions;
    
    event LiquidityAdded(address indexed provider, uint256 amount);
    event PositionOpened(address indexed trader, uint256 size, bool isLong);
    
    constructor() {
        owner = msg.sender;
    }
    
    function addLiquidity() external payable {
        require(msg.value > 0, "Must send ETH");
        totalLiquidity += msg.value;
        emit LiquidityAdded(msg.sender, msg.value);
    }
    
    function openPosition(uint256 size, bool isLong, uint256 entryPrice) external payable {
        require(msg.value > 0, "Need collateral");
        positions[msg.sender] = Position({
            size: size,
            collateral: msg.value,
            isLong: isLong,
            entryPrice: entryPrice
        });
        emit PositionOpened(msg.sender, size, isLong);
    }
}
