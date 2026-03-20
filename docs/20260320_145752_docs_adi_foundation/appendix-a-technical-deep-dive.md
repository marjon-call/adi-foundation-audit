---
source: https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive
crawled_at: 2026-03-20T14:57:52.643562
---

#### [hashtag](https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive\#a1.-rollup-specification-summary)    A1. Rollup Specification (Summary)

ADI Network is a zkRollup: A Layer-2 technology that uses zero-knowledge validity proofs to guarantee the correctness of every state transition. All transactions are executed on ADI L2 and collected into batches. For each batch, a zkProof is generated, demonstrating that the resulting state is valid.

This proof is then submitted to Ethereum L1, where it is verified by a dedicated contract. Only if the proof is valid does Ethereum finalize the new state, which means invalid batches can never be accepted.

#### [hashtag](https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive\#a2.-transaction-lifecycle-from-adi-to-ethereum-finality)    A2. Transaction Lifecycle — From ADI to Ethereum Finality

![](https://docs.adi.foundation/~gitbook/image?url=https%3A%2F%2F64618043-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FaY6Y0qQjP3BUSOiQFsEV%252Fuploads%252F1KRN0OumfoGKs8qm34vz%252Funknown.png%3Falt%3Dmedia%26token%3D103f8fc8-36f1-411b-9bca-97a16c03fec8&width=768&dpr=3&quality=100&sign=52cbbb6c&sv=2)

#### [hashtag](https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive\#a3.-key-features-of-the-adi-zkrollup-architecture)    A3. Key Features of the ADI zkRollup Architecture

- Scalability. Each ADI L2 instance supports roughly 2,000–10,000 TPS. Where additional throughput or specialization is needed, separate L3 chains can be deployed on top.

- Gas Fees. By batching transactions and compressing proofs, the system reduces fees by 90–95% compared with L1 Ethereum. Gas is paid in ADI via the Custom Gas Token model, removing the need to manage ETH separately.
ZK Finality & Security. Soft confirmations by Sequencer. Final settlement on Ethereum once the proof is verified.

- Ethereum Compatibility & Bridging. Contracts, tooling, and EVM standards work without modification, ensuring smooth deployment and migration. ADI supports seamless bridging and messaging between L1 and L2, and includes trust-minimized pathways.


#### [hashtag](https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive\#a6.-cross-chain-messaging)    A6. Cross‑Chain Messaging

A unified bridging portal interface allows users to deposit or withdraw assets between Ethereum (L1), ADI (L2), and specialized L3s. All communication is trust-minimized: messages are proven as part of the ZK proof, ensuring rapid finality when moving data or assets back to L1.

#### [hashtag](https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive\#a7.-enterprise-middleware-hyperledger-firefly)    A7. Enterprise Middleware (Hyperledger FireFly)

Middleware is included to simplify integration for enterprises and governments. It auto-generates REST APIs for deployed smart contracts, provides reliable event streaming with guaranteed delivery, and integrates with DID/KYC services.

#### [hashtag](https://docs.adi.foundation/appendix/appendix-a-technical-deep-dive\#a8.-modularity-and-l3-expansion)    A8. Modularity & L3 Expansion

The network supports additional L3 chains that applications, technical needs, privacy needs, or jurisdictions can tailor. These L3s inherit ADI L2 security while offering compliance segmentation, higher privacy, or performance tuning. This approach allows governments, enterprises, or sector-specific networks to operate their own domain while remaining part of the ADI ecosystem.

[PreviousADI Tokenomics Overviewchevron-left](https://docs.adi.foundation/adi-token/adi-tokenomics-overview) [NextAppendix B - Governancechevron-right](https://docs.adi.foundation/appendix/appendix-b-governance)

Last updated 3 months ago