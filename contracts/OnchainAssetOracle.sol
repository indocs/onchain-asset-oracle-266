// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Ownable.sol";

/// @title OnchainAssetOracle
/// @notice Simple on-chain asset price oracle controlled by a single owner
contract OnchainAssetOracle is Ownable {
    // Asset symbol (or identifier) mapped to its price
    mapping(string => uint256) private _prices;

    // Events
    event PriceUpdated(string indexed asset, uint256 price);

    /// @notice Gets the price for a given asset identifier
    /// @param asset The asset identifier (e.g., symbol like "ETH", or any string key)
    /// @return price The latest price stored for the asset
    function getPrice(string memory asset) public view returns (uint256 price) {
        return _prices[asset];
    }

    /// @notice Sets the price for a given asset. Only the contract owner can call.
    /// @param asset The asset identifier
    /// @param price The price to set (in a chosen unit, e.g., 18 decimals fixed point represented as integer)
    function setPrice(string memory asset, uint256 price) public onlyOwner {
        _prices[asset] = price;
        emit PriceUpdated(asset, price);
    }

    /// @notice Convenience function to reset price for an asset to zero
    /// @param asset The asset identifier
    function resetPrice(string memory asset) external onlyOwner {
        _prices[asset] = 0;
        emit PriceUpdated(asset, 0);
    }
}
