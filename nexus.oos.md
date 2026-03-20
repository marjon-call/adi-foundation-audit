# Out of Scope

## Directories
- `system-contracts/` — explicitly out of scope per bounty program

## Categories
- zkProof verification algorithm (covered by a separate bounty program)
- Vendor-specific or third-party modules not maintained by ADI Foundation, including Matter Labs libraries or external vendor components that are:
  - Not part of the officially tagged source code repositories specified in scope
  - Not under ADI Foundation's direct maintenance or review process
- Imported contracts or dependencies not written by the core ADI team, unless they are modified and part of the deployed on-chain ABI targeted in scope
- Vulnerabilities shared with vendor-maintained code (e.g., Matter Labs) already fixed in the vendor's public codebase prior to report submission
- Theoretical vulnerabilities without proof or demonstration
- Compiler concerns without an exploit ("old version", "pragma not pinned")
- Style, redundancy, best practices, gas/packing optimizations
- Front-run/MEV-only profit scenarios that do not break invariants or cause loss/theft
- Social engineering attacks
- Public zero-day vulnerabilities

## Files
- `l1-contracts/contracts/dev-contracts/` — test/development contracts
- `l2-contracts/contracts/dev-contracts/` — test/development contracts (if present)
- All files under `lib/` directories (third-party dependencies)
- All files under `test/` directories (test infrastructure)
