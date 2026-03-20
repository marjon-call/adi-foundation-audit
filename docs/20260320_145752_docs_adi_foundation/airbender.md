---
source: https://docs.adi.foundation/adi-network-components/airbender
crawled_at: 2026-03-20T14:57:52.647930
---

- ZKsync Airbender is a new ZK proof system.

- [**ADI Network**](https://docs.adi.foundation/adi-network-components/overview) utilized an **“operating system”** based on ZKsync OS **.**


### [hashtag](https://docs.adi.foundation/adi-network-components/airbender\#what-is-airbender)    What is Airbender?

Airbender is ZKsync's next-generation proof system, purpose-built to enable efficient ZK proofs of RISC-V bytecode execution. Built on the foundation of highly optimized STARK/FRI implementations, Airbender is designed to support long-term scaling strategy by being fast, cheap, and flexible to a wide range of use cases (without compromising security).

### [hashtag](https://docs.adi.foundation/adi-network-components/airbender\#key-features)    Key Features

- RISC-V 32I+M instruction set

- AIR constraints

- Optimized DEEP STARK/FRI proofs

- Mersenne31 prime field

- Blake2s + Blake3 hash function


The name “Airbender” is a reference to AIR constraints (Arithmetic Intermediate Representation).

### [hashtag](https://docs.adi.foundation/adi-network-components/airbender\#proving-pipeline)    Proving Pipeline

The proving process follows a structured six-stage pipeline designed for optimal performance and resource utilization:

- **Stage 1 - Witness Generation**: Computes Low-Degree Extensions (LDEs) of witness data and generates trace commitments. This stage establishes the foundational data structures for the proof.

- **Stage 2 - Lookup and Memory Argument**: Configures lookup tables and memory arguments, establishing the infrastructure for efficient verification of memory operations and table lookups.

- **Stage 3 - STARK Quotient Polynomial**: Computes the primary STARK quotient polynomial, which encodes the constraint satisfaction proof for the main circuit.

- **Stage 4 - DEEP Polynomial**: Implements FRI batching optimizations to reduce the overall proof size and verification complexity.

- **Stage 5 - FRI IOPP Generation**: Produces the final Interactive Oracle Proof of Proximity (FRI proof) that enables efficient verification.

- **Stage 6 - SNARK Wrapper:** Wrap the final FRI proof into a final FFLONK proof, which gets posted and verified on-chain.


[PreviousRunner Flowchevron-left](https://docs.adi.foundation/adi-network-components/runner-flow) [NextWhitepaperchevron-right](https://docs.adi.foundation/whitepaper)

Last updated 5 months ago