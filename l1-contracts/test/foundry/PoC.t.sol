// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";

// ============================================================================
// MINIMAL INTERFACES — do NOT import from project source (cross-profile breaks)
// ============================================================================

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

interface IBridgehub {
    function owner() external view returns (address);
    function admin() external view returns (address);
    function getZKChain(uint256 _chainId) external view returns (address);
    function getAllZKChains() external view returns (address[] memory);
    function getAllZKChainChainIDs() external view returns (uint256[] memory);
    function chainTypeManager(uint256 _chainId) external view returns (address);
    function baseToken(uint256 _chainId) external view returns (address);
    function baseTokenAssetId(uint256 _chainId) external view returns (bytes32);
    function assetIdIsRegistered(bytes32 _baseTokenAssetId) external view returns (bool);
    function migrationPaused() external view returns (bool);
    function settlementLayer(uint256 _chainId) external view returns (uint256);
}

interface IMessageRoot {
    function BRIDGE_HUB() external view returns (address);
    function chainCount() external view returns (uint256);
    function chainIndex(uint256 _chainId) external view returns (uint256);
    function chainIndexToId(uint256 _chainIndex) external view returns (uint256);
    function chainRegistered(uint256 _chainId) external view returns (bool);
    function getAggregatedRoot() external view returns (bytes32);
    function getChainRoot(uint256 _chainId) external view returns (bytes32);
}

interface IChainTypeManager {
    function BRIDGE_HUB() external view returns (address);
    function owner() external view returns (address);
    function protocolVersion() external view returns (uint256);
    function validatorTimelock() external view returns (address);
    function admin() external view returns (address);
    function getZKChain(uint256 _chainId) external view returns (address);
    function getChainAdmin(uint256 _chainId) external view returns (address);
}

interface IL1AssetRouter {
    function L1_WETH_TOKEN() external view returns (address);
    function nativeTokenVault() external view returns (address);
    function l2BridgeAddress(uint256 _chainId) external view returns (address);
    function isWithdrawalFinalized(uint256 _chainId, uint256 _l2BatchNumber, uint256 _l2MessageIndex) external view returns (bool);
}

interface IL1Nullifier {
    function BRIDGE_HUB() external view returns (address);
    function l1AssetRouter() external view returns (address);
    function l1NativeTokenVault() external view returns (address);
    function isWithdrawalFinalized(uint256 _chainId, uint256 _l2BatchNumber, uint256 _l2MessageIndex) external view returns (bool);
    function l2BridgeAddress(uint256 _chainId) external view returns (address);
}

interface IL1ERC20Bridge {
    function L1_NULLIFIER() external view returns (address);
    function L1_ASSET_ROUTER() external view returns (address);
    function L1_NATIVE_TOKEN_VAULT() external view returns (address);
    function isWithdrawalFinalized(uint256 l2BatchNumber, uint256 l2MessageNumber) external view returns (bool);
}

interface INativeTokenVault {
    function chainBalance(uint256 chainId, bytes32 assetId) external view returns (uint256);
    function tokenAddress(bytes32 assetId) external view returns (address);
}

interface IGovernance {
    function owner() external view returns (address);
    function securityCouncil() external view returns (address);
    function minDelay() external view returns (uint256);
    function isOperation(bytes32 _id) external view returns (bool);
    function isOperationPending(bytes32 _id) external view returns (bool);
    function isOperationReady(bytes32 _id) external view returns (bool);
    function isOperationDone(bytes32 _id) external view returns (bool);
}

interface IValidatorTimelock {
    function executionDelay() external view returns (uint256);
}

interface IGetters {
    function getVerifier() external view returns (address);
    function getAdmin() external view returns (address);
    function getPendingAdmin() external view returns (address);
    function getBridgehub() external view returns (address);
    function getChainTypeManager() external view returns (address);
    function getChainId() external view returns (uint256);
    function getBaseToken() external view returns (address);
    function getBaseTokenAssetId() external view returns (bytes32);
    function baseTokenGasPriceMultiplierNominator() external view returns (uint128);
    function baseTokenGasPriceMultiplierDenominator() external view returns (uint128);
    function getTotalBatchesCommitted() external view returns (uint256);
    function getTotalBatchesVerified() external view returns (uint256);
    function getTotalBatchesExecuted() external view returns (uint256);
    function getTotalPriorityTxs() external view returns (uint256);
    function isValidator(address _address) external view returns (bool);
}

interface IRollupL1DAValidator {
    function isBlobAvailable(bytes32 _blobCommitment) external view returns (bool);
}

// ============================================================================
// PoC TEST CONTRACT
// ============================================================================

contract PoCTest is Test {
    // ========================================================================
    // PROXY ADDRESSES (use these — proxies hold state)
    // ========================================================================

    // ADI Base Token (ERC20 proxy) — impl: 0x9cb8142aEBBcdc60AF7c97Af897A67A8f3CA71C2
    address constant ADI_TOKEN = 0x8B1484d57abBE239bB280661377363b03c89CaEa;

    // Bridgehub Proxy — impl: 0xcf1c73439c85f7eB9d4439dAf398Fd6392d176E6
    address constant BRIDGEHUB = 0x7a38c18a229Ef8a0AE7104Ba272A46280f2d59Cb;

    // Message Root Proxy — impl: 0x5BaC331B75f3bF88148bfb0be2a76be4FBb05417
    address constant MESSAGE_ROOT = 0x783e8Cb57366888F84d815fd53c3aeE99b2d6d37;

    // Chain Type Manager Proxy — impl: 0x721e27269ce348F71bdAAd7B7b033Afa60e404e0
    address constant CHAIN_TYPE_MANAGER = 0x08A1D2962fC29AA46e869A1E7561112cc1026EfA;

    // L1 Asset Router Proxy — impl: 0x47eec6F57c7E84391Ba6C9Ac976537d0DB0bb257
    address constant L1_ASSET_ROUTER = 0xf25227EFAD2046d19777A4CA540b5C016Df7fe7A;

    // L1 Nullifier Proxy — impl: 0x64E12498Afe66FAD714417E3fA7824E67189b31d
    address constant L1_NULLIFIER = 0x5E5a72077dFB354Dfe61200b8f31fa491F9B9Cea;

    // Native Token Vault Proxy — impl: 0x2FC2a2dB562046C732d3aB0f4e1c1F62C3eE8e3E
    address constant NATIVE_TOKEN_VAULT = 0x0A0F8912162Ff83A036883dbaDA42efF647a3065;

    // Server Notifier Proxy — impl: 0xDc64B98F394A8bf980F777631352029C9114e2e6
    address constant SERVER_NOTIFIER = 0xd477bd7f14F9A26ebd51827EFB1d40a41f71b70C;

    // ========================================================================
    // DIRECT ADDRESSES (not behind proxy)
    // ========================================================================

    // Diamond Proxy (ZK Chain diamond — ADI Chain on L1)
    address constant DIAMOND_PROXY = 0x0583Ef2B6416cb7B287406438B940E4d99680C5B;

    // Dual Verifier
    address constant DUAL_VERIFIER = 0x28E31e2B74bc38c6cd58CF282807fCBa8C00C529;

    // Governance
    address constant GOVERNANCE = 0x7200B8B09950b27bdF785c4c8E592c4AB141e5f7;

    // Chain Admin
    address constant CHAIN_ADMIN = 0x2d6E82F1f8fba89a67cc8d742B12633db4732Ca7;

    // Proxy Admin
    address constant PROXY_ADMIN = 0x8140aBB60c9AfB5241D90af948Cfa7644b2D3217;

    // Validator Timelock
    address constant VALIDATOR_TIMELOCK = 0x406f329645E323B1bd1C020a219e30E6DAf4f899;

    // Rollup DA Validator
    address constant ROLLUP_DA_VALIDATOR = 0x45D594304087A359dC60a502f5c35d62DfeCDDA7;

    // Avail DA Validator
    address constant AVAIL_DA_VALIDATOR = 0x2A7343629Ba7125BC7822aA132fee77bC0516Db4;

    // Validium DA Validator
    address constant VALIDIUM_DA_VALIDATOR = 0x3dBBd9f8e558E36398C9B366435121642b5d7aae;

    // L1 ERC20 Bridge
    address constant L1_ERC20_BRIDGE = 0xfA8B5EA9b8d36a72Eb0ba66Cc7aBc83d9deeC3B8;

    // Default Upgrade
    address constant DEFAULT_UPGRADE = 0x5400558dC0F72Da34260C946147dEB8711Cde491;

    // Multicall3
    address constant MULTICALL3 = 0xcA11bde05977b3631167028862bE2a173976CA11;

    // Bytecode Supplier
    address constant BYTECODE_SUPPLIER = 0x6E369e616dd5A5Cb0Cd410f541C784033de89042;

    // ========================================================================
    // COMMON EXTERNAL TOKENS (Ethereum Mainnet)
    // ========================================================================
    address constant WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
    address constant USDC = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;
    address constant USDT = 0xdAC17F958D2ee523a2206206994597C13D831ec7;

    // ========================================================================
    // ADI Chain ID
    // ========================================================================
    uint256 constant ADI_CHAIN_ID = 36900;

    // ========================================================================
    // SETUP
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
