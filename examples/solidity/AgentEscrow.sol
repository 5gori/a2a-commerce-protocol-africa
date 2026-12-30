// SPDX-License-Identifier: MIT
// Solidity Smart Contract Escrow for A2A Commerce Protocol Africa (optional on-chain mode)
pragma solidity ^0.8.20;

contract AgentEscrow {
    struct Deal {
        address payer;
        address payee;
        uint256 amount;
        bool released;
        bytes32 proofHash;
    }

    mapping(bytes32 => Deal) public deals;

    event EscrowCreated(bytes32 indexed id, address payer, address payee, uint256 amount);
    event Released(bytes32 indexed id);

    function createEscrow(bytes32 id, address payee) external payable {
        require(deals[id].payer == address(0), "Exists");
        deals[id] = Deal(msg.sender, payee, msg.value, false, bytes32(0));
        emit EscrowCreated(id, msg.sender, payee, msg.value);
    }

    function release(bytes32 id, bytes32 proof) external {
        Deal storage d = deals[id];
        require(msg.sender == d.payer || msg.sender == d.payee, "Unauthorized");
        require(!d.released, "Already released");
        d.proofHash = proof;
        d.released = true;
        payable(d.payee).transfer(d.amount);
        emit Released(id);
    }
}
