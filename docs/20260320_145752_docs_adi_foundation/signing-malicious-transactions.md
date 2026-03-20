---
source: https://docs.adi.foundation/for-new-users/signing-malicious-transactions
crawled_at: 2026-03-20T14:57:52.639032
---

### [hashtag](https://docs.adi.foundation/for-new-users/signing-malicious-transactions\#why-you-should-care-about-spoof-malicious-transactions)    Why You Should Care About Spoof / Malicious Transactions

- Even though the blockchain is immutable and secure by design, the _interface_ — what you see when you sign a transaction — can be manipulated. You may think you are approving one thing (e.g. a swap, or an NFT mint) when in fact you are signing a malicious or a phishing transaction. This is often called [“UI spoofing” or “phishing contract” attacksarrow-up-right](https://www.cyfrin.io/blog/secure-dapps-against-ui-spoofing-part-1-decoding-transactions?utm_source=chatgpt.com).

- Recent incidents are rising. For example, signature-based exploits have led to [significant losses in 2025 via phishing flowsarrow-up-right](https://www.bitget.com/news/detail/12560604954396?utm_source=chatgpt.com).

- Some scams do not rely on private key theft; they trick you into approving a contract that later drains tokens. Once you sign, [blockchain rules make the execution irreversiblearrow-up-right](https://www.ledger.com/academy/somethings-phishy-how-to-keep-your-crypto-safe-against-scams?utm_source=chatgpt.com).


### [hashtag](https://docs.adi.foundation/for-new-users/signing-malicious-transactions\#common-attacks)    Common Attacks

Attack Type

Description / Risk

**UI Spoofing / Phishing Contracts**

A dApp or malicious site shows a benign transaction interface but encodes malicious calldata (e.g. unlimited token approvals, fund draining). You see something benign, signs, and get exploited. ( [cyfrin.ioarrow-up-right](https://www.cyfrin.io/blog/secure-dapps-against-ui-spoofing-part-1-decoding-transactions?utm_source=chatgpt.com))

**Address Poisoning / Spoofed Addresses**

A scammer sends tiny amounts from addresses that mimic legitimate ones. You copy the wrong address, sending funds to attacker. ( [Ledgerarrow-up-right](https://www.ledger.com/academy/topics/security/what-are-address-poisoning-attacks-in-crypto-and-how-to-avoid-them?utm_source=chatgpt.com))

**Unrestricted/Unlimited Approvals / Blind Signatures**

Granting unlimited permissions to unknown or untrusted contracts gives them ongoing access to your funds or tokens. ( [netcoins.comarrow-up-right](https://www.netcoins.com/blog/ethereum-wallet-security-best-practices?utm_source=chatgpt.com))

**Malicious or Unaudited Smart Contracts / Unaudited dApps**

Interacting with dApps without a public audit or community reputation increases the risk of hidden malicious behavior. ( [startupdefense.ioarrow-up-right](https://www.startupdefense.io/cyberattacks/dapp-phishing?utm_source=chatgpt.com))

### [hashtag](https://docs.adi.foundation/for-new-users/signing-malicious-transactions\#best-practices)    Best Practices

Here’s what you should do to protect yourself.

- **Always review transaction details before signing**: Check recipient address, amounts, allowances, and whether the transaction matches your intent. Use whitelists for addresses in your wallets as much as possible. If transaction text looks unreadable or unclear, do not sign. ( [BlockSecarrow-up-right](https://blocksecteam.medium.com/demystifying-phishing-contracts-on-ethereum-and-how-to-avoid-them-cf1a4218f6fc?utm_source=chatgpt.com))

- **Use hardware wallets (cold wallets) if possible**. This ensures the private key never touches the internet or a potentially compromised device. ( [Ledgerarrow-up-right](https://www.ledger.com/academy/somethings-phishy-how-to-keep-your-crypto-safe-against-scams?utm_source=chatgpt.com))

- **Prefer minimal permissions / scope-based approvals**: Avoid granting unlimited permission; only approve what is strictly required for a given operation. Periodically review and revoke unnecessary approvals. ( [startupdefense.ioarrow-up-right](https://www.startupdefense.io/cyberattacks/dapp-phishing?utm_source=chatgpt.com))

- **Segregate assets across multiple wallets**: Keep long-term holdings in a “cold / safe” wallet; use a separate “interaction wallet” for risky or experimental dApps. ( [Ledgerarrow-up-right](https://www.ledger.com/academy/somethings-phishy-how-to-keep-your-crypto-safe-against-scams?utm_source=chatgpt.com))

- **Avoid suspicious links, bookmark trusted sites, verify URLs** — don’t use search results casually; phishing often comes via fake sites or typosquatted domains. ( [Ledgerarrow-up-right](https://www.ledger.com/academy/somethings-phishy-how-to-keep-your-crypto-safe-against-scams?utm_source=chatgpt.com))

- **Limit exposure: avoid interacting with unknown or un-audited dApps**. Prefer dApps with audit reports, good reputation, and visible community feedback. ( [startupdefense.ioarrow-up-right](https://www.startupdefense.io/cyberattacks/dapp-phishing?utm_source=chatgpt.com))

- **Keep your Wallets and Extensions Updated**: Wallet app, browser extensions, OS — patching helps prevent exploitation of known vulnerabilities. ( [onekey.soarrow-up-right](https://onekey.so/blog/ecosystem/enable-blind-signing-why-when-and-how-to-stay-safe/?utm_source=chatgpt.com))


### [hashtag](https://docs.adi.foundation/for-new-users/signing-malicious-transactions\#further-reading)    Further Reading

- What Are Address Poisoning Attacks in Crypto and How to Avoid Them by Ledger ( [Blogarrow-up-right](https://www.ledger.com/academy/topics/security/what-are-address-poisoning-attacks-in-crypto-and-how-to-avoid-them?utm_source=chatgpt.com))

- Demystifying Phishing Contracts on Ethereum and How to Avoid Them by BlockSec ( [Mediumarrow-up-right](https://blocksecteam.medium.com/demystifying-phishing-contracts-on-ethereum-and-how-to-avoid-them-cf1a4218f6fc?utm_source=chatgpt.com))

- Secure dApps Against UI Spoofing (Part 1): Decoding Transactions by Cyfrin. ( [cyfrin.ioarrow-up-right](https://www.cyfrin.io/blog/secure-dapps-against-ui-spoofing-part-1-decoding-transactions?utm_source=chatgpt.com))

- How to Spot Malicious dApps by Trust Wallet. ( [Trust Walletarrow-up-right](https://trustwallet.com/blog/security/how-to-spot-malicious-dapps?utm_source=chatgpt.com))

- How to Secure My Crypto Wallet: Essential Tips by Tangem Wallet blog ( [Tangem Walletarrow-up-right](https://tangem.com/en/blog/post/how-to-secure-my-crypto-wallet/?utm_source=chatgpt.com))

- Crypto Phishing Scams And How To Avoid Them by Ledger’s “Something’s Phishy” guide ( [Ledgerarrow-up-right](https://www.ledger.com/academy/somethings-phishy-how-to-keep-your-crypto-safe-against-scams?utm_source=chatgpt.com))


[PreviousADI's Mission & Visionchevron-left](https://docs.adi.foundation/) [NextProtect Yourself From Imposterschevron-right](https://docs.adi.foundation/for-new-users/protect-yourself-from-imposters)

Last updated 3 months ago