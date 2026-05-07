// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract TicketToken is ERC20 {
    uint256 public ticketPrice;
    address public owner;

    constructor(
        string memory name,
        string memory symbol,
        uint256 totalSupply,
        uint256 ticketPriceInWei
    ) ERC20(name, symbol) {
        owner = msg.sender;
        ticketPrice = ticketPriceInWei;
        _mint(msg.sender, totalSupply * (10 ** decimals()));
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the contract owner");
        _;
    }

    function buyTicket() external payable {
        require(msg.value >= ticketPrice, "Insufficient ETH sent");
        require(balanceOf(owner) >= 1 * (10 ** decimals()), "No tickets available");
        _transfer(owner, msg.sender, 1 * (10 ** decimals()));
    }

    function returnTicket() external {
        require(balanceOf(msg.sender) >= 1 * (10 ** decimals()), "No ticket to return");
        _transfer(msg.sender, owner, 1 * (10 ** decimals()));
        (bool sent, ) = payable(msg.sender).call{value: ticketPrice}("");
        require(sent, "ETH refund failed");
    }

    function withdrawFunds() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds to withdraw");
        (bool sent, ) = payable(owner).call{value: balance}("");
        require(sent, "Withdraw failed");
    }

    receive() external payable {}
}
