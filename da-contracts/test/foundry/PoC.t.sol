// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";

// ============================================================================
// MINIMAL INTERFACES — do NOT import from project source (cross-profile breaks)
// ============================================================================

interface IL1DAValidator {
    struct L1DAValidatorOutput {
        bytes32 stateDiffHash;
        bytes32 blobsLinearHash;
        uint256 blobsOpeningPoint;
        bytes blobsOpeningCommitment;
    }

    function checkDA(
        uint256 _chainId,
        uint256 _batchNumber,
        bytes32 _l2DAValidatorOutputHash,
        bytes calldata _operatorDAInput,
        uint256 _maxBlobsSupported
    ) external returns (L1DAValidatorOutput memory output);
}

interface IRollupL1DAValidator is IL1DAValidator {
    function publishBlobs(bytes calldata _pubdataCommitments) external;
    function isBlobAvailable(bytes32 _blobCommitment) external view returns (bool);
    function publishedBlobCommitments(bytes32 _blobCommitment) external view returns (uint256 blockOfPublishing);
}

interface IAvailBridge {
    function verifyBlobLeaf(bytes calldata proof) external view returns (bool);
}

// ============================================================================
// PoC TEST CONTRACT
// ============================================================================

contract PoCTest is Test {
    // ========================================================================
    // L1 DA VALIDATOR ADDRESSES (Ethereum Mainnet)
    // ========================================================================

    // Rollup DA Validator — validates rollup-mode data availability
    address constant ROLLUP_DA_VALIDATOR = 0x45D594304087A359dC60a502f5c35d62DfeCDDA7;

    // Avail DA Validator — validates data availability via Avail network
    address constant AVAIL_DA_VALIDATOR = 0x2A7343629Ba7125BC7822aA132fee77bC0516Db4;

    // Validium DA Validator — validates validium-mode data availability
    address constant VALIDIUM_DA_VALIDATOR = 0x3dBBd9f8e558E36398C9B366435121642b5d7aae;

    // ========================================================================
    // RELATED L1 ADDRESSES
    // ========================================================================

    // Diamond Proxy (ZK Chain) — the chain that uses these DA validators
    address constant DIAMOND_PROXY = 0x0583Ef2B6416cb7B287406438B940E4d99680C5B;

    // Bridgehub
    address constant BRIDGEHUB = 0x7a38c18a229Ef8a0AE7104Ba272A46280f2d59Cb;

    // ========================================================================
    // ADI CHAIN ID
    // ========================================================================
    uint256 constant ADI_CHAIN_ID = 36900;

    // ========================================================================
    // SETUP — forks Ethereum Mainnet (DA validators are L1 contracts)
    // ========================================================================

    function setUp() public {
        vm.createSelectFork(vm.envString("MAINNET_RPC_URL"));
    }

    // ========================================================================
    // PoC — fill in your exploit below
    // ========================================================================

    function test_PoC() public {
        // Write your PoC here
    }
}
