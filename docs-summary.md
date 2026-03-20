# ADI Chain Documentation Summary

**Prepared for:** Smart Contract Security Audit
**Source:** docs.adi.foundation (crawled 2026-03-20)
**Scope:** 33 documentation pages

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [Network Details and Deployments](#2-network-details-and-deployments)
3. [L1 Contract Addresses (Mainnet)](#3-l1-contract-addresses-mainnet)
4. [Bridge Mechanics](#4-bridge-mechanics)
5. [Execution Layer Deep Dive](#5-execution-layer-deep-dive)
6. [Bootloader](#6-bootloader)
7. [Execution Environment (EE)](#7-execution-environment-ee)
8. [System Component](#8-system-component)
9. [System Hooks](#9-system-hooks)
10. [Runner Flow](#10-runner-flow)
11. [Double Resource Accounting (Gas Model)](#11-double-resource-accounting-gas-model)
12. [Airbender Proof System](#12-airbender-proof-system)
13. [Transaction Processing](#13-transaction-processing)
14. [Account Abstraction and Gas Abstraction](#14-account-abstraction-and-gas-abstraction)
15. [Token Mechanics and Economics](#15-token-mechanics-and-economics)
16. [Governance](#16-governance)
17. [Compliance and Regulatory Constraints](#17-compliance-and-regulatory-constraints)
18. [MEV Considerations](#18-mev-considerations)
19. [Known Limitations and Unsupported Features](#19-known-limitations-and-unsupported-features)
20. [External Node Architecture](#20-external-node-architecture)

---

## 1. Architecture Overview

- ADI Chain is a **Layer-2 zkRollup** secured by Ethereum, built on **ZKsync's Atlas and Airbender stacks** (zkStack).
- Transactions execute off-chain on L2, are batched, proven via zero-knowledge validity proofs (STARK compressed to SNARK), and finalized on Ethereum L1.
- **EVM-compatible** -- developers deploy standard Ethereum smart contracts with minimal modifications.
- Supports **Layer-3 chains** on top of the L2 for compliance-segmented, jurisdiction-specific, or sector-specific domains. L3s inherit L2 security.
- **$ADI is the custom native gas token** (not ETH). All transactions on L2 and L3 require $ADI for gas via zkStack's Custom Gas Token capability.
- The execution layer is a **Rust program** compiled to two targets:
  - **x86**: used in the sequencer (forward-running mode).
  - **RISC-V**: fed to the Airbender prover for validity proof generation (proving mode).

### Core Components

- **Sequencer**: Orders and executes transactions; runs in high-availability with hot failover; uses restricted networking to mitigate spam/DoS.
- **Prover**: Based on Airbender; GPU-accelerated STARK-to-SNARK compression; sub-minute proofs, sub-second for smaller batches.
- **L1 Verifier & Bridge**: Ethereum contracts verify submitted batches and update the state root. Outbox/Inbox mechanism supports secure message execution. Near-instant withdrawals after proof acceptance.
- **Enterprise Middleware**: Hyperledger FireFly integration; auto-generates REST APIs for deployed contracts; reliable event streaming with guaranteed delivery; integrates with DID/KYC services.

### Throughput

- Each L2 instance supports roughly **2,000--10,000 TPS**.
- Gas fees reduced **90--95%** compared to L1 Ethereum.

---

## 2. Network Details and Deployments

### Mainnet

| Property | Value |
|---|---|
| Network Name | `ADI Network` |
| RPC URL | `https://rpc.adifoundation.ai/` |
| Chain ID | `36900` |
| Currency Symbol | `ADI` |
| Block Explorer | `https://explorer.adifoundation.ai/` |
| Alt Block Explorer | `https://explorer-bls.adifoundation.ai/` |
| L1 ADI Token Contract | `0x8b1484d57abbe239bb280661377363b03c89caea` (Ethereum mainnet) |
| Bridge | `https://bridge.adifoundation.ai/` |

### Testnet

| Property | Value |
|---|---|
| Network Name | `ADI Network AB Testnet` |
| RPC URL | `https://rpc.ab.testnet.adifoundation.ai/` |
| Chain ID | `99999` |
| Currency Symbol | `ADI` |
| Block Explorer | `https://explorer.ab.testnet.adifoundation.ai/` |
| L1 ADI Token Contract (Sepolia) | `0x2a98b46fe31ba8be05ef1ce3d36e1f80db04190d` |
| Bridge | `https://bridge.ab.testnet.adifoundation.ai/` |
| Faucet | `http://faucet.ab.testnet.adifoundation.ai/` |

---

## 3. L1 Contract Addresses (Mainnet)

### Core Contracts

| Component | Address |
|---|---|
| Base Token (ERC20) | `0x8b1484d57abbe239bb280661377363b03c89caea` |
| Diamond Proxy | `0x0583ef2b6416cb7b287406438b940e4d99680c5b` |
| Dual Verifier | `0x28e31e2b74bc38c6cd58cf282807fcba8c00c529` |
| Multicall3 | `0xca11bde05977b3631167028862be2a173976ca11` |
| Default Upgrade | `0x5400558dc0f72da34260c946147deb8711cde491` |
| Governance | `0x7200b8b09950b27bdf785c4c8e592c4ab141e5f7` |
| Chain Admin | `0x2d6e82f1f8fba89a67cc8d742b12633db4732ca7` |
| Proxy Admin | `0x8140abb60c9afb5241d90af948cfa7644b2d3217` |
| Validator Timelock | `0x406f329645e323b1bd1c020a219e30e6daf4f899` |
| Rollup DA Validator | `0x45d594304087a359dc60a502f5c35d62dfecdda7` |
| Avail DA Validator | `0x2a7343629ba7125bc7822aa132fee77bc0516db4` |
| Validium DA Validator | `0x3dbbd9f8e558e36398c9b366435121642b5d7aae` |

### Bridge Contracts

| Component | Address |
|---|---|
| ERC20 Bridge L1 | `0xfa8b5ea9b8d36a72eb0ba66cc7abc83d9deec3b8` |
| L1 Asset Router | `0xf25227efad2046d19777a4ca540b5c016df7fe7a` |
| L1 Nullifier | `0x5e5a72077dfb354dfe61200b8f31fa491f9b9cea` |

### System Infrastructure

| Component | Address |
|---|---|
| Bridgehub Proxy | `0x7a38c18a229ef8a0ae7104ba272a46280f2d59cb` |
| Message Root Proxy | `0x783e8cb57366888f84d815fd53c3aee99b2d6d37` |
| Chain Type Manager Proxy | `0x08a1d2962fc29aa46e869a1e7561112cc1026efa` |
| Native Token Vault | `0x0a0f8912162ff83a036883dbada42eff647a3065` |
| Bytecode Supplier | `0x6e369e616dd5a5cb0cd410f541c784033de89042` |
| Server Notifier | `0xd477bd7f14f9a26ebd51827efb1d40a41f71b70c` |

### Account Abstraction Entrypoints (L2)

| Version | Address |
|---|---|
| EntryPoint V0.7 | `0x0000000071727De22E5E9d8BAf0edAc6f37da032` |
| EntryPoint V0.8 | `0x4337084d9e255ff0702461cf8895ce9e3b5ff108` |

---

## 4. Bridge Mechanics

- Unified bridging portal for deposits/withdrawals between Ethereum (L1), ADI (L2), and L3s.
- All cross-chain communication is **trust-minimized**: messages are proven as part of the ZK proof.
- The **Outbox/Inbox mechanism** enables secure message execution.
- Near-instant withdrawals after proof acceptance on L1.
- L1->L2 transactions: no validation step; value is **minted on L2** as funds are locked in the L1 bridge. Deployment transactions from L1 are **not currently supported**.
- Public inputs to the ZK proof include state commitments (pre/post), messaging data, DA validation, and input validation.

---

## 5. Execution Layer Deep Dive

The execution layer implements the state transition function. It takes block data and initial state as input, computes the new state.

### Two Running Modes

1. **Forward Running Mode (Sequencer)**: Runs on x86 with OS, uses default memory allocator, Oracle's Rust implementation as input. Some checks (e.g., Merkle proof verification for storage reads) can be skipped.
2. **Proving Running Mode (Prover)**: Runs on bare RISC-V without OS. Memory management is manual. No standard non-determinism sources. All behavior must be fully deterministic and provable.

### Main Components

- **Bootloader**: Entry point; initializes system, reads block context, processes transactions.
- **Execution Environment (EE)**: VM abstraction; interprets bytecode within frames.
- **System**: Provides IO (storage, events, L1 messages, oracles) and memory management interfaces.

---

## 6. Bootloader

The bootloader implements the blockchain protocol:

1. Initialize the system
2. Read block context from oracle
3. Read and parse transaction
4. Validate transaction
5. Execute transaction
6. Save transaction result
7. Repeat 3-6 until no more transactions
8. Finalize block

### Configuration Parameters (Security-Relevant)

- `ONLY_SIMULATE`: Skips validation; used for call simulation in the node.
- `IS_PROVING_ENVIRONMENT`: Skips some checks during sequencing.
- `SPECIAL_ADDRESS_SPACE_BOUND`: Range of addresses (starting from 0) where system contracts can be deployed.
- `AA_ENABLED`: Whether native account abstraction is enabled.

### Compilation Flags

- `code_in_kernel_space`: Enables normal contract execution for addresses in `[0, SPECIAL_ADDRESS_SPACE_BOUND]`.
- `transfers_to_kernel_space`: Enables token transfers to addresses in `[0, SPECIAL_ADDRESS_SPACE_BOUND]`. The bootloader itself at address `0x8001` is always allowed to receive transfers (fee collection).
- `charge_priority_fee`: Enables EIP-1559 priority fee charging.
- `evm-compatibility`: Enables all previous flags.

### Block Header

- Uses Ethereum format with modifications:
  - `state_root`: Set to `0` (not the actual state root).
  - `transactions_root`: Uses a **rolling hash** instead of Patricia Merkle tree root.
  - `receipts_root`: Set to `0`.
  - `logs_bloom`: Set to `0`.
  - `gas_limit`: Constant, not yet defined; likely **10--15M**.
  - `gas_used`: TBD whether pubdata is included.
  - `extra_data`: TBD, possibly `gas_per_pubdata`.
  - `mix_hash`: Set to `0`; will be random after consensus is provided.
  - `beneficiary`: Set to operator (fee) address.

---

## 7. Execution Environment (EE)

- Abstraction for a VM; defines its own bytecode format, interpreter, resource consumption, and internal frame state.
- Initialized and managed by the bootloader.
- **Preemption points** (yield back to bootloader):
  - External call request
  - Deployment request
  - External call completed
  - Deployment completed
- EE-specific bootloader functionality:
  - Call modifier support
  - Static context detection
  - Caller gas adjustment (e.g., 63/64 rule for EVM)
  - Deployment preparation (init code checks, address derivation)

---

## 8. System Component

- Passed to all EEs by the bootloader; provides memory, IO, and oracle access.
- Generic over memory, IO, oracles, and allocators.
- Two concrete implementations: one for sequencer, one for prover.
- **IO Subsystem**: Abstracts over storage implementation. Each implementation charges resources differently per EE type.
- **Memory Subsystem**: Provides heap buffers to EEs; heaps are valid for EE lifetime; return data must be moved to dedicated memory area.
- **IOSubsystem vs IOSubsystemExt**: Weaker `IOSubsystem` is passed to EEs; stronger `IOSubsystemExt` is available to the bootloader only.
- Implementations that differ between forward-running and proving: Allocator, Stack, IOOracle, Logger.

---

## 9. System Hooks

System hooks are triggered by calls to specific **system addresses** within `[0, SPECIAL_ADDRESS_SPACE_BOUND]`.

### Precompiles (at standard EVM addresses)

- `ecrecover`, `sha256`, `ripemd-160`, `identity`, `modexp`, `ecadd`, `ecmul`, `ecpairing`

### System Contracts

- **L1 Messenger System Hook**: Sends messages to L1. Input encoded as `sendToL1(bytes)` following Solidity ABI. Decodes input and records message via system method.
- **L2 Base Token System Hook**: Implements `withdraw(address)` and `withdrawWithMessage(address,bytes)` for base token withdrawals.
- **Contract Deployer System Hook**: Implements `setDeployedCodeEVM(address,bytes)`. Allows setting arbitrary deployed EVM bytecode at any address. **Can only be called by a special system address.** Used exclusively by protocol upgrade transactions approved through governance.

---

## 10. Runner Flow

- The runner coordinates calls into execution environments using a **callstack of EE states**.
- Implemented as an infinite loop dispatching spawn requests (external call or deployment).
- Breaks out when callstack becomes empty.

### Call Request Flow

1. Start frame for call
2. Run call preparation in system (returns callee bytecode, transfer token value, charge gas per EE policy)
3. Create new EE state, push to callstack
4. Execute frame
- Special case: if callee is a system address, System Hooks are used instead of a new EE.

### Deployment Request Flow

1. Start frame for deployment preparation
2. EE computes deployed address, performs checks, charges gas
3. Create new EE state for constructor, push to callstack
4. Start constructor frame
5. **Set nonce to 1** (EIP-161)
6. Perform token transfer
7. Execute constructor
8. If successful, system deploys code; if reverted, frame is reverted

---

## 11. Double Resource Accounting (Gas Model)

ADI tracks **two resource types** simultaneously:

### 1. Execution Environment Resource: Ergs

- Corresponds to EVM gas; maintains EVM gas equivalence.
- Gas-related transaction fields are interpreted as EVM gas.
- Ergs can be limited per frame (caller keeps remainder).

### 2. Native Resource

- Models off-chain cost of processing (primarily proving and publishing data).
- Intuition: "how many RISC-V cycles it takes to prove a given computation."
- **If a transaction runs out of native resources, the entire transaction is reverted.**
- **If exhausted during validation, the transaction is considered invalid.**
- Native resources are passed fully from frame to frame; **a call cannot limit how much the callee spends**.

### Native Resource Limit Derivation

- `nativePerGas := gasPrice / nativePrice` (where `nativePrice` is a constant set by the operator; for L1->L2 txs, a code constant is used instead)
- `nativeLimit := gasLimit * nativePerGas`
- After execution, pubdata is charged from native resources.
- `deltaGas := (nativeUsed / nativePerGas) - gasUsed`
- If `deltaGas > 0`, it is added to `gasUsed` and charged from ergs.
- Users can increase native limit by raising gas limit OR gas price (priority fee).
- Standard `eth_estimateGas` assumes no priority fee and adds enough gas for native resources.

---

## 12. Airbender Proof System

- ZKsync's next-generation proof system for RISC-V bytecode execution proofs.
- **RISC-V 32I+M instruction set**.
- Uses **AIR constraints** (Arithmetic Intermediate Representation).
- Optimized **DEEP STARK/FRI** proofs.
- **Mersenne31 prime field**.
- Hash functions: **Blake2s + Blake3**.

### Six-Stage Proving Pipeline

1. **Witness Generation**: Computes LDEs of witness data, generates trace commitments.
2. **Lookup and Memory Argument**: Configures lookup tables and memory arguments.
3. **STARK Quotient Polynomial**: Computes primary STARK quotient polynomial encoding constraint satisfaction.
4. **DEEP Polynomial**: FRI batching optimizations to reduce proof size.
5. **FRI IOPP Generation**: Produces final FRI proof (Interactive Oracle Proof of Proximity).
6. **SNARK Wrapper**: Wraps final FRI proof into **FFLONK proof** for on-chain verification.

---

## 13. Transaction Processing

### L2 Transaction Flow

1. **Parsing**: Extract transaction details.
2. **Resource Calculation**: Compute gas limits, intrinsic costs; check bounded by block gas limit; subtract calldata and intrinsic gas costs.
3. **Nonce Validation**: Incremental nonces (like Ethereum); checked via account model method through System storage access.
4. **Account Model Validation**: Balance check for token transfer, signature verification, nonce increase.
5. **Fee Charging**: Compute `gas_price * gas_limit`, transfer to bootloader's formal address (`0x8001`).
6. **Pubdata Validation**: Charge for pubdata size produced after validation.
7. **Execution**: Call or deployment via account model's execution method.
8. **Post-Execution Pubdata Check**: Verify enough resources remain for pubdata.
9. **Refund**: Unused resources refunded.

### L1 -> L2 Transactions

- **No validation step**.
- Value is **minted** on L2 (funds locked in L1 bridge).
- **Deployment transactions from L1 are not supported**.

---

## 14. Account Abstraction and Gas Abstraction

- Supports native EVM flows and **ERC-4337-style** account abstraction overlay.
- **No audited "default paymaster" contracts are shipped** by the protocol. Users must deploy/integrate their own.
- Recommended smart account: **ZeroDev Kernel v3.1** (used for official non-custodial ADI Wallet); MIT licensed.
- Recommended bundler: **Pimlico Bundler** (does not work in safe mode due to missing `debug_trace` support on RPC).
- EntryPoint V0.7 and V0.8 deployed on L2 (see addresses above).

---

## 15. Token Mechanics and Economics

### $ADI Token

- **Token standard**: ERC-20
- **Genesis supply**: 999,999,999 (no minting for rewards)
- **Indicative initial price**: $1.00 per ADI
- **Initial circulating supply at TGE**: ~58.6M ADI (~5.8%)
- **Classified as**: Utility token under MiCA Article 3(1)(9)
- **No investment/ownership rights**: No equity, dividends, profit-share, redemption at par, or claims on assets.
- Staking rewards are **non-inflationary**, funded from treasury/allocated pools.

### Token Allocation

| Category | % | Tokens | Cliff | Vesting |
|---|---|---|---|---|
| Community Fund | 35% | 349,999,999 | None (1.39% at TGE) | 72 months |
| Treasury Reserves | 25% | 249,999,999 | None (5% at TGE) | 108 months |
| Private Investors | 12% | 119,999,999 | 12 months | 72 months |
| Partnerships | 10% | 99,999,999 | 12 months | 72 months |
| Team | 10% | 99,999,999 | 12 months | 72 months |
| Token Incentivization Pool | 4% | 39,999,999 | None (100% at TGE) | Immediate |
| Liquidity | 4% | 39,999,999 | None (100% at TGE) | Immediate |

- During the first year, tokens unlock monthly on the **9th of each month**.

### Token Utility

1. **Native gas token**: Required for all L2/L3 transactions, smart contract executions, dApp interactions, transfers.
2. **Settlement medium**: Ecosystem and dApp-level fees settled in ADI.
3. **Staking & yield**: Treasury-backed pool; avoids minting; supports long-term value preservation.
4. **Governance**: To be activated post-deployment of governance contracts (currently dormant).

### Dirham Stablecoin

- ADI Chain serves as infrastructure for a **regulated Dirham-backed stablecoin**.
- Developed and issued by **IHC, First Abu Dhabi Bank, and ADQ**.
- All stablecoin transactions (mint/burn/transfer/settlement) require $ADI for gas.

---

## 16. Governance

- **At launch, no tokenholder governance is active.**
- The Charter establishes a governance framework but it remains **dormant** until an Activation Resolution.
- Activation requires:
  1. Deployment and audit of governance smart contracts
  2. Publication of detailed Governance Specifications
  3. Filing of updated documents with **ADGM Registrar** within required regulatory window
- Governance contract address on L1: `0x7200b8b09950b27bdf785c4c8e592c4ab141e5f7`
- Chain Admin address on L1: `0x2d6e82f1f8fba89a67cc8d742b12633db4732ca7`
- **Validator Timelock** on L1: `0x406f329645e323b1bd1c020a219e30e6daf4f899`

---

## 17. Compliance and Regulatory Constraints

### Regulatory Framework

- ADI Foundation operates under **Abu Dhabi Global Market (ADGM)** framework.
- ADI token whitepaper complies with **MiCA (EU Regulation 2023/1114)**, Title II.
- Whitepaper notified 2025-12-01; version 1.0; authors: Herman Stohniiev (ADI), Dr. Peter Merc (Lemur Legal).
- ADI is listed/admitted to trading on **Kraken** (Payward Global Solutions Limited) in EU/EEA.

### FATF / ADGM Travel Rule

- The Foundation itself does **not** act as a VASP.
- **L3 operators, partners, or ecosystem participants** providing custodial services, exchanges, or transfer agent functions **must comply** with FATF Travel Rule (Recommendation 16) and ADGM regulations.
- Foundation may provide technical tools/guidance to support L3 operators.

### L3 Compliance Design

- L3 chains enable compliance-segmented domains by jurisdiction, sector, or policy.
- Policymakers and enterprises retain control over rules while remaining interoperable with the broader network.
- Intended for payments, digital identity, registries, healthcare, logistics, tokenized RWAs.

### Security-Relevant Implications

- The `Contract Deployer System Hook` (`setDeployedCodeEVM`) can set arbitrary bytecode at any address but is restricted to a special system address and governance-approved upgrade transactions.
- Protocol upgrades flow through the **Default Upgrade** contract (`0x5400558dc0f72da34260c946147deb8711cde491`) and **Validator Timelock** (`0x406f329645e323b1bd1c020a219e30e6daf4f899`).

---

## 18. MEV Considerations

- ADI uses a **private mempool** (private pool). Pending transactions are not visible to public searchers.
- This blocks classic mempool sniping and most sandwich setups.
- **Does not prevent** economic MEV from protocol rules, liquidity design, or block construction choices.
- The sequencer has discretion to include, exclude, or re-order transactions.
- Private mempool protection applies **only on ADI L2**. Bridged transactions on Ethereum enter public mempools.

---

## 19. Known Limitations and Unsupported Features

- **ERC-7702**: Not supported on mainnet or testnet.
- **ERC-4844**: Not supported on mainnet or testnet.
- **`debug_traceCall` with custom tracers**: Not supported on RPC.
- **Block explorer contract verification**: Does not currently work properly.
- **Bundler safe mode**: Does not work due to missing `debug_trace` support.
- **External nodes**: Read-only; cannot submit transactions or participate in sequencing/proving/validation.
- **L1->L2 deployment transactions**: Not supported.
- **`state_root` in block header**: Set to 0 (not the actual state root).
- **`receipts_root` and `logs_bloom`**: Set to 0 in block headers.

---

## 20. External Node Architecture

- External nodes are **read-only ZK rollup followers** that replay L2 blocks from the canonical main node.
- Three components:
  - `external_node`: Replays blocks, maintains local state/RPC, serves JSON-RPC + metrics.
  - `cloudflared-tcp-proxy`: Forwards block replay data.
  - `proof-sync`: Syncs proving artifacts from Azure Blob storage (proofs are downloaded, not generated locally).
- JSON-RPC on `localhost:3050`; Prometheus metrics on `localhost:3312/metrics`.
- Requires an **archive-capable Ethereum L1 RPC endpoint**.
- Data stored in RocksDB.

---

## Data Availability

- Three DA validators are deployed on L1, indicating support for multiple DA modes:
  - **Rollup DA Validator**: `0x45d594304087a359dc60a502f5c35d62dfecdda7`
  - **Avail DA Validator**: `0x2a7343629ba7125bc7822aa132fee77bc0516db4`
  - **Validium DA Validator**: `0x3dbbd9f8e558e36398c9b366435121642b5d7aae`
- Pubdata (state diffs and required preimages) must be published to the settlement layer for state recoverability.
- Transactions must have sufficient resources to pay for their share of pubdata.
