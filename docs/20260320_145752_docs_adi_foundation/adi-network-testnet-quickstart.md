---
source: https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart
crawled_at: 2026-03-20T14:57:52.645948
---

You can use all standard EVM tooling for ADI Network Testnet. You can find instructions for bridging testnet ADI and ETH to the ADI Network Testnet in the [Network Details](https://docs.adi.foundation/how-to-start/adi-network-testnet-details) page.

To get started with Foundry or Hardhat, follow the steps below:

## [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#deploying-to-adi-network-testnet)    Deploying to ADI Network Testnet

Below are setup examples for **Foundry** and **Hardhat 3** (with Viem or Ethers).
Select your preferred setup tab:

* * *

Foundry Setup

Hardhat 3 with Viem

Hardhat 3 with Ethers

## [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#foundry-setup-1)    Foundry Setup

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-1.-the-counter-contract-code)    1\. The Counter contract code

Copy

```
contract Counter {
    uint256 public number;

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }
}
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-2.-create-a-new-foundry-project)    2\. Create a new Foundry project

Copy

```
forge init Counter
cd Counter
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-3.-build-the-project)    3\. Build the project

Copy

```
forge build
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-4.-set-your-private-key-for-deploying-ensure-that-it-has-some-balance)    4\. Set your private key for deploying, ensure that it has some balance

Copy

```
export TESTNET_PRIVATE_KEY="0x..."
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-5.-create-counter.sol-file-and-put-the-contract-code-inside)    5\. Create `counter.sol` file and put the contract code inside.

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-6.-create-counter.s.sol-and-put-the-script-inside-the-script-will-deploy-the-counter-contract)    6\. Create `counter.s.sol` and put the script inside, the script will deploy the counter contract

Copy

```
// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Counter} from "../src/Counter.sol";

contract CounterScript is Script {
    Counter public counter;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        counter = new Counter();

        vm.stopBroadcast();
    }
}
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-7.-deploy-the-contract)    7\. Deploy the contract

circle-check

Command returns the address of the deployed contract. This address, in further steps, is expressed as `$DEPLOYED_CONTRACT_ADDRESS`

Copy

```
forge script script/Counter.s.sol \
--rpc-url https://rpc.ab.testnet.adifoundation.ai \
--broadcast --private-key $TESTNET_PRIVATE_KEY
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-8.-set-the-number-value)    8\. Set the number value

Copy

```
cast send $DEPLOYED_CONTRACT_ADDRESS \
"setNumber(uint256)" 5 \
--rpc-url https://rpc.ab.testnet.adifoundation.ai \
--private-key $TESTNET_PRIVATE_KEY
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-9.-get-the-latest-number-value)    9\. Get the latest number value

Copy

```
cast call $DEPLOYED_CONTRACT_ADDRESS \
"number()" \
--rpc-url https://rpc.ab.testnet.adifoundation.ai
```

## [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#hardhat-3-with-viem-1)    Hardhat 3 with Viem

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-1.-create-a-new-project-folder)    1\. Create a new project folder

Copy

```
mkdir hardhat-example
cd hardhat-example
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-2.-initialize-a-new-hardhat-3-project-with-node-test-runner-and-viem)    2\. Initialize a new Hardhat 3 project with Node Test Runner and Viem.

Copy

```
npx hardhat --init
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-3.-add-adi-network-testnet-to-hardhat.config.ts-file-and-configure-the-ignition-required-confirmatio)    3\. Add ADI Network Testnet to `hardhat.config.ts` file and configure the ignition required confirmations.

Copy

```
  ignition: {
    requiredConfirmations: 1,
  },
  networks: {
    adiTestnet: {
      type: 'http',
      chainType: 'generic',
      url: 'https://rpc.ab.testnet.adifoundation.ai',
      accounts: [configVariable('TESTNET_PRIVATE_KEY')],
    },
  },
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-4.-ensure-that-the-module-file-ignition-modules-counter.ts-contains-the-following-code)    4\. Ensure that the module file `ignition/modules/counter.ts` contains the following code

Copy

```
import { buildModule } from '@nomicfoundation/hardhat-ignition/modules';

export default buildModule('CounterModule', (m) => {
  const counter = m.contract('Counter');

  m.call(counter, 'increment', []);

  return { counter };
});
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-5.-add-your-private-key-to-the-keystore-as-testnet_private_key)    5\. Add your private key to the keystore as `TESTNET_PRIVATE_KEY` .

Copy

```
npx hardhat keystore set $TESTNET_PRIVATE_KEY
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-6.-compile-and-deploy-the-example-contract)    6\. Compile and deploy the example contract

circle-check

Command returns the address of the deployed contract. This address, in further steps, is expressed as `$DEPLOYED_CONTRACT_ADDRESS` , if it appears inside the scripts described below, replace it with the actual contract address.

Copy

```
npx hardhat compile
npx hardhat ignition deploy ignition/modules/Counter.ts --network adiTestnet
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-7.-create-a-new-script-file-in-the-scripts-folder-called-increment.ts)    7\. Create a new script file in the `scripts` folder called `increment.ts` .

Copy

```
touch scripts/increment.ts
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-8.-copy-paste-the-script-below)    8\. Copy/paste the script below.

Copy

```
import { network } from 'hardhat';
import { type Abi, defineChain } from 'viem';

const CONTRACT_ADDRESS = '$DEPLOYED_CONTRACT_ADDRESS';

const adiChain = defineChain({
  id: 99999,
  name: 'ADI Chain',
  network: 'adiTestnet',
  nativeCurrency: { name: 'ADI', symbol: 'ADI', decimals: 18 },
  rpcUrls: { default: { http: ['https://rpc.ab.testnet.adifoundation.ai'] } },
});

const { viem } = await network.connect('adiChain');

const publicClient = await viem.getPublicClient({ chain: adiChain });
const [senderClient] = await viem.getWalletClients({ chain: adiChain });
if (!senderClient) throw new Error('No wallet client. Set TESTNET_PRIVATE_KEY in hardhat config.');

const counterContract = await viem.getContractAt('Counter', CONTRACT_ADDRESS, {
  client: { public: publicClient, wallet: senderClient },
});

const initialCount = await publicClient.readContract({
  address: CONTRACT_ADDRESS,
  abi: counterContract.abi as Abi,
  functionName: 'number',
});
console.log('Initial count:', initialCount);

const tx = await senderClient.writeContract({
  address: CONTRACT_ADDRESS,
  abi: counterContract.abi as Abi,
  functionName: 'increment',
});
await publicClient.waitForTransactionReceipt({ hash: tx });
console.log('Transaction sent successfully');

const newCount = await publicClient.readContract({
  address: CONTRACT_ADDRESS,
  abi: counterContract.abi as Abi,
  functionName: 'number',
});
console.log('New count:', newCount);
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-9.-run-the-script)    9\. Run the script

Copy

```
npx hardhat run scripts/increment.ts
```

## [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#hardhat-3-with-ethers-1)    Hardhat 3 with Ethers

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-1.-create-a-new-project-folder-1)    1\. Create a new project folder

Copy

```
mkdir hardhat-example
cd hardhat-example
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-2.-initialize-a-new-hardhat-3-project-with-mocha-and-ethers.js)    2\. Initialize a new Hardhat 3 project with Mocha and Ethers.js.

Copy

```
npx hardhat --init
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-3.-add-adi-network-testnet-to-the-hardhat.config.ts-file-and-configure-the-ignition-required-confirm)    3\. Add ADI Network Testnet to the `hardhat.config.ts` file and configure the ignition required confirmations.

Copy

```
  ignition: {
    requiredConfirmations: 1,
  },
  networks: {
    adiTestnet: {
      type: 'http',
      chainType: 'generic',
      url: 'https://rpc.ab.testnet.adifoundation.ai/',
      accounts: [configVariable('TESTNET_PRIVATE_KEY')],
    },
  },
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-4.-add-your-private-key-to-the-keystore-as-testnet_private_key)    4\. Add your private key to the keystore as `TESTNET_PRIVATE_KEY` .

Copy

```
npx hardhat keystore set TESTNET_PRIVATE_KEY
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-5.-ensure-that-the-module-file-ignition-modules-counter.ts-contains-the-following-code)    5\. Ensure that the module file `ignition/modules/counter.ts` contains the following code

Copy

```
import { buildModule } from '@nomicfoundation/hardhat-ignition/modules';

export default buildModule('CounterModule', (m) => {
  const counter = m.contract('Counter');

  m.call(counter, 'increment', []);

  return { counter };
});
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-6.-compile-and-deploy-the-example-contract-1)    6\. Compile and deploy the example contract.

circle-check

Command returns the address of the deployed contract. This address, in further steps, is expressed as `$DEPLOYED_CONTRACT_ADDRESS` , if it appears inside the scripts described below, replace it with the actual contract address.

Copy

```
npx hardhat compile
npx hardhat ignition deploy ignition/modules/Counter.ts --network adiTestnet
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-7.-create-a-new-script-file-in-the-scripts-folder-called-increment.ts-1)    7\. Create a new script file in the `scripts` folder called `increment.ts`.

Copy

```
touch scripts/increment.ts
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-8.-copy-paste-the-script-below-1)    8\. Copy/paste the script below.

Copy

```
import { network } from 'hardhat';

const CONTRACT_ADDRESS = '$DEPLOYED_CONTRACT_ADDRESS';

const { ethers } = await network.connect({
  network: 'adiTestnet',
  chainType: 'generic',
});

const [sender] = await ethers.getSigners();

const contract = await ethers.getContractAt('Counter', CONTRACT_ADDRESS, sender);

const initialCount = await contract.x();
console.log('Initial count:', initialCount);

const tx = await contract.increment();
await tx.wait();
console.log('Transaction sent successfully');

const newCount = await contract.number();
console.log('New count:', newCount);
```

#### [hashtag](https://docs.adi.foundation/how-to-start/adi-network-testnet-quickstart\#id-9.-run-the-script-1)    9\. Run the script

Copy

```
npx hardhat run scripts/increment.ts
```

* * *

[PreviousADI Network Testnet Detailschevron-left](https://docs.adi.foundation/how-to-start/adi-network-testnet-details) [NextOverviewchevron-right](https://docs.adi.foundation/adi-network-components/overview)

Last updated 3 months ago