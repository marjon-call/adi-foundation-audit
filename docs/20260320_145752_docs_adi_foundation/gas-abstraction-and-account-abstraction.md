---
source: https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction
crawled_at: 2026-03-20T14:57:52.644318
---

You can leverage either native EVM flows or overlay ERC-4337-style account abstraction.

We do not ship audited “default paymaster” contracts. You are free to integrate with external AA infrastructure or deploy and own your own paymaster / smart-account stack.

circle-exclamation

What is not supported currently:

- ERC-7702


### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#supported-aa-paths)    Supported AA Paths

For both paths, we recommend auditing as a final step.

#### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#erc-4337-via-pimlico-and-permissionless.js)    ERC-4337 via Pimlico & `permissionless.js`

Using [Pimlicoarrow-up-right](https://docs.pimlico.io/) \+ `permissionless.js` gives you a fully functional smart-account and paymaster stack on any EVM-compatible network, including zkOS.

We recommend using the battle-tested [Pimlico Bundlerarrow-up-right](https://docs.pimlico.io/references/bundler).

circle-info

**Note**: at time of writing, the Bundler does not work in safe mode due to missing `debug_trace` support on the RPC, therefore other bundlers will likely also not work if they require safe mode by default.

Smart account that works flawlessly on ADI Chain (`v3.1` is used for the official non-custodial ADI Wallet), MIT licensed: [https://github.com/zerodevapp/kernelarrow-up-right](https://github.com/zerodevapp/kernel)

#### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#custom-paymaster-smart-account-deployment)    Custom Paymaster / Smart-Account Deployment

You may deploy your own paymaster contracts and smart accounts. If you choose this path:

- Use a battle-tested base (e.g. a known ERC-4337 Paymaster template)

- Adapt to your tokenomics, gas-sponsorship rules, UI requirements


### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#contracts)    Contracts

Entrypoints `V0.7` and `V0.8` are deployed on the network:

- `V0.7`: `0x0000000071727De22E5E9d8BAf0edAc6f37da032`

- `V0.8`: `0x4337084d9e255ff0702461cf8895ce9e3b5ff108`


### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#further-reading)    Further Reading

### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#series-of-articles-from-alchemy-on-aa)    Series of Articles from Alchemy on AA

- [https://www.alchemy.com/blog/account-abstractionarrow-up-right](https://www.alchemy.com/blog/account-abstraction)

- [https://www.alchemy.com/blog/account-abstraction-paymastersarrow-up-right](https://www.alchemy.com/blog/account-abstraction-paymasters)

- [https://www.alchemy.com/blog/account-abstraction-wallet-creationarrow-up-right](https://www.alchemy.com/blog/account-abstraction-wallet-creation)

- [https://www.alchemy.com/blog/account-abstraction-aggregate-signaturesarrow-up-right](https://www.alchemy.com/blog/account-abstraction-aggregate-signatures)


#### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#more-solidity-focused-docs-from-openzeppelin)    More Solidity-Focused Docs from OpenZeppelin

- On smart accounts: [https://docs.openzeppelin.com/community-contracts/account-modulesarrow-up-right](https://docs.openzeppelin.com/community-contracts/account-modules)

- On paymasters: [https://docs.openzeppelin.com/community-contracts/paymastersarrow-up-right](https://docs.openzeppelin.com/community-contracts/paymasters)


#### [hashtag](https://docs.adi.foundation/how-to-start/gas-abstraction-and-account-abstraction\#paymaster-examples)    Paymaster Examples

- Pimlico: [https://github.com/pimlicolabs/singleton-paymasterarrow-up-right](https://github.com/pimlicolabs/singleton-paymaster)

- Baseline example from `eth-infinitism` : [https://github.com/eth-infinitism/account-abstraction/blob/develop/contracts/core/BasePaymaster.solarrow-up-right](https://github.com/eth-infinitism/account-abstraction/blob/develop/contracts/core/BasePaymaster.sol)


[PreviousThe Bridgechevron-left](https://docs.adi.foundation/how-to-start/the-bridge) [NextRun Your Own Nodechevron-right](https://docs.adi.foundation/how-to-start/run-your-own-node)

Last updated 3 months ago