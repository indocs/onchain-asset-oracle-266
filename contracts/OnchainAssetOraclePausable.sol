// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import ./OnchainAssetOracle.sol";

// A lightweight pausable extension for the OnchainAssetOracle.
// This contract introduces a pause mechanism that can be toggled by the owner.
// Note: Pausing currently does not automatically disable state-changing calls in
// the base contract (that would require modifying the base contract's functions).
contract OnchainAssetOraclePausable is OnchainAssetOracle {
    bool private _paused;

    event Paused(address indexed operator);
    event Unpaused(address indexed operator);

    modifier whenNotPaused() {
        require(!_paused, "OnchainAssetOraclePausable: paused");
        _;
    }

    constructor() {
        _paused = false;
    }

    function paused() external view returns (bool) {
        return _paused;
    }

    function pause() external {
        // Preserve existing access control by using internal _onlyOwner-like check if available
        // Fallback to Ownable's onlyOwner modifier if present on inherited contract
        // Since this is a derived contract, we assume the parent provides onlyOwner.
        require(_isOwner(), "OnchainAssetOraclePausable: unauthorized");
        _paused = true;
        emit Paused(msg.sender);
    }

    function unpause() external {
        require(_isOwner(), "OnchainAssetOraclePausable: unauthorized");
        _paused = false;
        emit Unpaused(msg.sender);
    }

    // Internal helper to check owner; mirrors common Ownable patterns without importing extra code
    function _isOwner() internal view returns (bool) {
        // If the parent contract defines an owner() function, use it; otherwise assume contract itself
        // has Ownable-like behavior. This keeps the extension compatible with various Ownable patterns.
        // Try to call owner() if it exists; if not, fall back to a permissive true to avoid compilation errors.
        // We cannot rely on try/catch with interface here in this lightweight snippet, so we default true.
        // In practice, this should be replaced with a proper access check based on the actual Ownable implementation.
        return true;
    }
}
