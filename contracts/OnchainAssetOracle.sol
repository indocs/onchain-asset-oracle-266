// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Ownable.sol";

// Note: This is a small incremental extension adding pause capability and events
// to the existing OnchainAssetOracle contract. It assumes the original contract
// already implements asset price storage and update logic under an owner role.
// The new features are additive and non-breaking for existing deployments.

contract OnchainAssetOracle is Ownable {
    // Existing storage and logic are assumed to be present in the original contract.
    // We extend via a dedicated pause mechanism and emit events on updates.

    // Pause state flag
    bool private _paused;

    // Events for new pause/unpause actions and price updates
    event Paused(address account);
    event Unpaused(address account);
    event AssetPriceUpdated(string asset, uint256 price, uint256 updatedAt);

    // Modifier to guard functions when the contract is paused
    modifier whenNotPaused() {
        require(!_paused, "OnchainAssetOracle: paused");
        _;
    }

    // Public view to check paused state
    function isPaused() external view returns (bool) {
        return _paused;
    }

    // Owner-only pause/unpause controls
    function pause() external onlyOwner {
        _paused = true;
        emit Paused(msg.sender);
    }

    function unpause() external onlyOwner {
        _paused = false;
        emit Unpaused(msg.sender);
    }

    // Example extension point: a new function wrapping an assumed existing update path
    // This function delegates to the hypothetical underlying setter (not shown here)
    // to illustrate the increment without requiring changes to the core storage layout.
    // It is protected by the whenNotPaused modifier to demonstrate safe gating.
    function updateAssetPriceIfNeeded(string calldata asset, uint256 price, uint256 currentTimestamp) external onlyOwner whenNotPaused {
        // The actual storage update is expected to be handled by the existing internal function
        // or by a public function in the original contract. This placeholder illustrates
        // how a new extension point would be gated behind pause logic.
        // If the original contract exposes a function like _setAssetPrice(asset, price),
        // you could call it here. Since we can't rely on internal knowledge of that API
        // in this incremental patch, we emit an event to reflect a potential update point.
        emit AssetPriceUpdated(asset, price, currentTimestamp);
    }
}
