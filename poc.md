# ADI Foundation Smart Contracts — PoC Guide

## Overview

ADI Stack is a ZK rollup (L2) built on MatterLabs' ZKsync technology stack (zkOS). The L1 contracts are deployed on Ethereum mainnet. ADI Chain ID is **36900**.

- **Website**: https://adi.foundation
- **Docs**: https://docs.adi.foundation/
- **Mainnet Explorer**: https://explorer.adifoundation.ai/
- **Bridge**: https://bridge.adifoundation.ai/
- **Source Tag**: `zkos-v0.29.11` (commit `04346d566e7625ae42ec74861da409329f9f4a3d`)

## PoC Template

The PoC test template is at `l1-contracts/test/foundry/PoC.t.sol`. It includes:

- Minimal interfaces for all key contracts (no cross-profile imports)
- All 21 mainnet L1 contract addresses (checksummed), organized as proxy vs direct
- Common external tokens (WETH, USDC, USDT)
- ADI Chain ID constant (36900)
- Fork test setup using `MAINNET_RPC_URL`

### Running

```bash
cd l1-contracts
export MAINNET_RPC_URL="<your_ethereum_mainnet_rpc>"
forge test --fork-url $MAINNET_RPC_URL --match-contract PoCTest -vvv
```

## Deployed Contract Addresses (Ethereum Mainnet)

### Proxy Contracts (use these — they hold state)

| Contract | Proxy Address | Implementation |
|----------|--------------|----------------|
| ADI Token (ERC20) | `0x8B1484d57abBE239bB280661377363b03c89CaEa` | `0x9cb8142aEBBcdc60AF7c97Af897A67A8f3CA71C2` |
| Bridgehub | `0x7a38c18a229Ef8a0AE7104Ba272A46280f2d59Cb` | `0xcf1c73439c85f7eB9d4439dAf398Fd6392d176E6` |
| Message Root | `0x783e8Cb57366888F84d815fd53c3aeE99b2d6d37` | `0x5BaC331B75f3bF88148bfb0be2a76be4FBb05417` |
| Chain Type Manager | `0x08A1D2962fC29AA46e869A1E7561112cc1026EfA` | `0x721e27269ce348F71bdAAd7B7b033Afa60e404e0` |
| L1 Asset Router | `0xf25227EFAD2046d19777A4CA540b5C016Df7fe7A` | `0x47eec6F57c7E84391Ba6C9Ac976537d0DB0bb257` |
| L1 Nullifier | `0x5E5a72077dFB354Dfe61200b8f31fa491F9B9Cea` | `0x64E12498Afe66FAD714417E3fA7824E67189b31d` |
| Native Token Vault | `0x0A0F8912162Ff83A036883dbaDA42efF647a3065` | `0x2FC2a2dB562046C732d3aB0f4e1c1F62C3eE8e3E` |
| Server Notifier | `0xd477bd7f14F9A26ebd51827EFB1d40a41f71b70C` | `0xDc64B98F394A8bf980F777631352029C9114e2e6` |

### Direct Contracts (not behind proxy)

| Contract | Address |
|----------|---------|
| Diamond Proxy (ZK Chain) | `0x0583Ef2B6416cb7B287406438B940E4d99680C5B` |
| Dual Verifier | `0x28E31e2B74bc38c6cd58CF282807fCBa8C00C529` |
| Governance | `0x7200B8B09950b27bdF785c4c8E592c4AB141e5f7` |
| Chain Admin | `0x2d6E82F1f8fba89a67cc8d742B12633db4732Ca7` |
| Proxy Admin | `0x8140aBB60c9AfB5241D90af948Cfa7644b2D3217` |
| Validator Timelock | `0x406f329645E323B1bd1C020a219e30E6DAf4f899` |
| Rollup DA Validator | `0x45D594304087A359dC60a502f5c35d62DfeCDDA7` |
| Avail DA Validator | `0x2A7343629Ba7125BC7822aA132fee77bC0516Db4` |
| Validium DA Validator | `0x3dBBd9f8e558E36398C9B366435121642b5d7aae` |
| L1 ERC20 Bridge | `0xfA8B5EA9b8d36a72Eb0ba66Cc7aBc83d9deeC3B8` |
| Default Upgrade | `0x5400558dC0F72Da34260C946147dEB8711Cde491` |
| Multicall3 | `0xcA11bde05977b3631167028862bE2a173976CA11` |
| Bytecode Supplier | `0x6E369e616dd5A5Cb0Cd410f541C784033de89042` |

## Architecture Notes

- The Diamond Proxy (`0x0583...0C5B`) is the main ZK Chain entry point on L1, using a diamond/facet pattern with Admin, Executor, Getters, and Mailbox facets
- Bridgehub is the central registry that manages all ZK Chains — `getZKChain(36900)` returns the Diamond Proxy
- L1 Asset Router handles cross-chain token deposits/withdrawals via Bridgehub
- L1 Nullifier tracks deposit hashes and withdrawal finalization
- Native Token Vault holds bridged token balances per chain
- Governance contract has `minDelay = 0` currently
- All proxies use ERC1967 (TransparentUpgradeableProxy pattern)

## Bounty Program Rules

**Source**: HackenProof — ADI Foundation Smart Contracts

### In-Scope Vulnerabilities
- Theft or permanent loss of funds
- Unauthorized actions: bypassing access control
- Transaction ordering attacks that break invariants
- Logic attacks (behavior differs from business description)
- Upgradeable proxy misconfig
- Admin/key/guardian logic bypasses
- Finalization or message processing without valid verifier result
- Reentrancy, over/underflows, balance manipulation
- Contract execution flow issues

### Out of Scope
- zkProof verification algorithm (separate bounty)
- Vendor/Matter Labs code not under ADI's direct maintenance
- Theoretical vulnerabilities without PoC
- Compiler concerns without exploit
- Gas optimizations, style issues
- MEV-only profit scenarios that don't break invariants
- Social engineering
- Already-fixed vendor vulnerabilities

### Rewards
- Critical: $10,000
- High: $5,000
- Medium: $2,000
- Low: $200

### Requirements
- PoC required
- KYC required
- 150 reputation points required
- Use only `zkos-v0.29.11` tag source code
