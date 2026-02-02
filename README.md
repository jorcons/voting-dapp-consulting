# 🗳️ Immutable Citizen Participation System

A decentralized application (dApp) designed for transparent and secure public consultations. This system allows users to vote on municipal proposals via the Ethereum Sepolia network, ensuring each vote is unique, auditable, and tamper-proof.

## 🚀 Project Architecture

The project leverages a modern Web3 stack for robust performance and security:

* **Smart Contract:** Developed in Solidity 0.8.19 using the **Foundry** framework.
* **Blockchain:** Deployed on the **Ethereum Sepolia Testnet**.
* **Frontend:** Built with **Quasar Framework (Vue 3)** and **Ethers.js** for seamless blockchain interaction.

## 🔗 Blockchain Details

* **Contract Address:** `0x...YOUR_ADDRESS_HERE...`
* **Network:** Ethereum Sepolia (Testnet)
* **Status:** ✅ Live and verifiable on [Etherscan](https://sepolia.etherscan.io/address/0x...YOUR_ADDRESS_HERE...)

## 🛠️ Setup and Installation

### Smart Contract (Back-end)
We use Foundry for the contract lifecycle management:
```bash
# Compile contracts
forge build

# Run local tests
forge test