// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";

// ============================================================================
// MINIMAL INTERFACES — do NOT import from project source (cross-profile breaks)
// ============================================================================

interface IConsensusRegistry {
    struct BLS12_381PublicKey {
        bytes32 a;
        bytes32 b;
        bytes32 c;
    }

    struct BLS12_381Signature {
        bytes32 a;
        bytes16 b;
    }

    struct CommitteeValidator {
        bool leader;
        uint32 weight;
        BLS12_381PublicKey pubKey;
        BLS12_381Signature proofOfPossession;
    }

    struct LeaderSelectionAttr {
        uint64 frequency;
        bool weighted;
    }

    function owner() external view returns (address);
    function numValidators() external view returns (uint256);
    function getValidatorCommittee() external view returns (CommitteeValidator[] memory, LeaderSelectionAttr memory);
    function getNextValidatorCommittee() external view returns (CommitteeValidator[] memory, LeaderSelectionAttr memory);
    function add(
        address _validatorOwner,
        bool _validatorIsLeader,
        uint32 _validatorWeight,
        BLS12_381PublicKey calldata _validatorPubKey,
        BLS12_381Signature calldata _validatorPoP
    ) external;
    function remove(address _validatorOwner) external;
    function changeValidatorActive(address _validatorOwner, bool _isActive) external;
    function changeValidatorLeader(address _validatorOwner, bool _isLeader) external;
    function changeValidatorWeight(address _validatorOwner, uint32 _weight) external;
    function commitValidatorCommittee() external;
    function setCommitteeActivationDelay(uint256 _delay) external;
    function updateLeaderSelection(uint64 _frequency, bool _weighted) external;
}

interface IL2DAValidator {
    function validatePubdata(
        bytes32 _chainedLogsHash,
        bytes32 _logsRootHash,
        bytes32 _chainedMessagesHash,
        bytes32 _chainedBytecodesHash,
        bytes calldata _totalL2ToL1PubdataAndStateDiffs
    ) external returns (bytes32 outputHash);
}

interface IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transfer(address to, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

// ============================================================================
// PoC TEST CONTRACT
// ============================================================================

contract PoCTest is Test {
    // ========================================================================
    // ADI CHAIN (L2) CONTRACT ADDRESSES
    // ========================================================================

    // ConsensusRegistry — deployed as system contract on ADI Chain
    // Address TBD — needs to be discovered on ADI Chain explorer
    // address constant CONSENSUS_REGISTRY = 0x...;

    // ========================================================================
    // ADI CHAIN DETAILS
    // ========================================================================
    uint256 constant ADI_CHAIN_ID = 36900;

    // ========================================================================
    // L2 SYSTEM CONTRACT ADDRESSES (ZKsync standard addresses)
    // ========================================================================
    address constant L2_BOOTLOADER = address(0x8001);
    address constant L2_ACCOUNT_CODE_STORAGE = address(0x8002);
    address constant L2_NONCE_HOLDER = address(0x8003);
    address constant L2_KNOWN_CODES_STORAGE = address(0x8004);
    address constant L2_IMMUTABLE_SIMULATOR = address(0x8005);
    address constant L2_CONTRACT_DEPLOYER = address(0x8006);
    address constant L2_FORCE_DEPLOYER = address(0x8007);
    address constant L2_L1_MESSENGER = address(0x8008);
    address constant L2_MSG_VALUE_SIMULATOR = address(0x8009);
    address constant L2_BASE_TOKEN = address(0x800A);
    address constant L2_SYSTEM_CONTEXT = address(0x800B);
    address constant L2_PUBDATA_CHUNK_PUBLISHER = address(0x8011);
    address constant L2_COMPRESSOR = address(0x800E);

    // ========================================================================
    // SETUP — forks ADI Chain (L2)
    // ========================================================================

    function setUp() public {
        // ADI Chain RPC — use ZKSYNC_RPC_URL env var
        // Fallback: https://rpc.adifoundation.ai/
        vm.createSelectFork(vm.envString("ZKSYNC_RPC_URL"));
    }

    // ========================================================================
    // PoC — fill in your exploit below
    // ========================================================================

    function test_PoC() public {
        // Write your PoC here
    }
}
