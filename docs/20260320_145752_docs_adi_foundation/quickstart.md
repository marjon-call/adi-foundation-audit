---
source: https://docs.adi.foundation/core-components/quickstart
crawled_at: 2026-03-20T14:57:52.639487
---

A modular zkEVM framework, based on the zkSync stack, powers ADI’s scalability, security, and Ethereum equivalence.

- Sequencer. Orders and executes transactions, runs in a high-availability setup with hot failover, and uses restricted networking to mitigate spam and denial attacks.

- Prover. Based on Airbender and using STARK to SNARK compression. It is GPU-accelerated and optimized to deliver sub-minute proofs, with the capability of sub-second generation for smaller batches.

- L1 Verifier & Bridge. Ethereum contracts verify submitted batches and update the state root. The Outbox/Inbox mechanism supports secure message execution, enabling near-instant withdrawals after proof acceptance.


[PreviousWhat is MEV? How Can You Avoid It?chevron-left](https://docs.adi.foundation/for-new-users/what-is-mev-how-can-you-avoid-it) [NextZKSync: foundation of the stackchevron-right](https://docs.adi.foundation/core-components/publish-your-docs)

Last updated 5 months ago