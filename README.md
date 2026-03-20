# ADI Stack: Smart Contracts

ADI Stack is a layer 2 ZK rollup built on MatterLabs' ZKsync technology stack (zkOS), deployed on Ethereum mainnet. ADI Chain ID: **36900**.

This repository contains L1 and L2 smart contracts. Source tag: `zkos-v0.29.11`.

## Repository Structure

- `l1-contracts/` — L1 bridge, bridgehub, state transition, governance, upgrades (Foundry)
- `l2-contracts/` — L2 bridge, DA validators, consensus registry
- `da-contracts/` — Data availability validators (Rollup, Avail, Validium)
- `system-contracts/` — L2 system contracts (out of scope for this review)

## Build

```bash
git submodule update --init --recursive
cd l1-contracts && forge build
```

Or use the makefile:
```bash
make -f nexus.makefile
```

## PoC Tests

```bash
cd l1-contracts
export MAINNET_RPC_URL="<your_rpc>"
forge test --fork-url $MAINNET_RPC_URL --match-contract PoCTest -vvv
```

## Links

- [ADI Foundation](https://adi.foundation)
- [Docs](https://docs.adi.foundation/)
- [Explorer](https://explorer.adifoundation.ai/)
- [Bug Bounty](https://hackenproof.com/programs/adi-foundation-smart-contracts)

## License

Distributed under the terms of the MIT license. See [LICENSE-MIT](LICENSE-MIT).
