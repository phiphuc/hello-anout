# Hello Anout 🚀

My first Smart Contract deployed on the **Circle Arc Testnet**. 
Coming from a Java/Spring Boot background (VPBank), this project marks my initial step into Web3, Solidity, and the EVM ecosystem.

## 🌟 Overview
- **Network**: Circle Arc Testnet (L1)
- **Native Gas**: USDC (Stablecoin-powered L1)
- **Framework**: Foundry (Rust-based, blazing fast)
- **Language**: Solidity `^0.8.30`

## 🔗 Live Contract
- **Contract Address**: `0x325b7C94220A7b1F66271afCa9c5d46e97aeF8BC`
- **Arc Explorer**: [View on ArcScan](https://testnet.arcscan.app/address/0x325b7C94220A7b1F66271afCa9c5d46e97aeF8BC)

## 🛠️ Tech Stack & Concepts Learned
Unlike traditional Java application deployments:
- Contracts act like "Stored Procedures" residing permanently on the blockchain.
- No `main()` method; instead, execution is routed via function selectors.
- State modifications require gas fees (USDC on Arc), while read operations are free.

## 🚰 Faucet (Get Testnet USDC)
Circle Arc uses USDC as the native gas token. You need testnet USDC to deploy or modify state.

1. Create a wallet to get an address: `cast wallet new`
2. Go to the [Circle Faucet](https://faucet.circle.com/)
3. Select **Arc Testnet** and **USDC**.
4. Paste your address and request tokens (Requires a free Circle Dev account. 24h cooldown).
5. Verify balance:
   ```bash
   cast balance <YOUR_ADDRESS> --rpc-url https://rpc.testnet.arc.network --ether
   ```

## 🚀 Quick Start (Foundry)

### 1. Build
Compile the smart contract:
```bash
forge build
```

### 2. Test
Run the test suite written in Solidity:
```bash
forge test -vv
```

### 3. Interact (via Cast)
Read the current message (Free):
```bash
cast call 0x325b7C94220A7b1F66271afCa9c5d46e97aeF8BC "message()(string)" --rpc-url https://rpc.testnet.arc.network
```

Write a new greeting (Requires testnet USDC):
```bash
cast send 0x325b7C94220A7b1F66271afCa9c5d46e97aeF8BC "greet(string)" "gm Arc from VPBank" --rpc-url https://rpc.testnet.arc.network --private-key <YOUR_PRIVATE_KEY>
```

---
*Built as a stepping stone towards building fintech & payment solutions on Web3.*
