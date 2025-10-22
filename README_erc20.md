# ERC-20 Token Contract

This is a Solidity smart contract implementing the ERC-20 token standard with additional owner functionality.

## Features

- Standard ERC-20 token implementation
- Owner can mint new tokens
- Based on OpenZeppelin contracts for security

## Contract Details

- Contract Name: MyToken
- Inherits from: ERC20 and Ownable
- Constructor parameters:
  - name: Token name
  - symbol: Token symbol
  - initialSupply: Initial token supply to mint
  - owner: Address of the contract owner

## Functions

- `mint(address to, uint256 amount)`: Allows the owner to mint new tokens

## Installation

To compile and use this contract, you'll need:

- Node.js
- Solidity compiler
- OpenZeppelin contracts (install with `npm install @openzeppelin/contracts`)

## Usage

1. Deploy the contract with desired parameters
2. The owner can call the mint function to create new tokens
3. Standard ERC-20 functions (transfer, approve, etc.) work as expected