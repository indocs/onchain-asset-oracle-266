// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OnchainAssetOracle.sol";

// Lightweight extension that exposes a getter for the latest price if the
// base contract exposes a price state variable as accessible storage.
contract OnchainAssetOracleExtensions is OnchainAssetOracle {
    // Returns the latest price stored in the base oracle.
    function getLatestPrice() external view returns (uint256) {
        // price is assumed to be defined in OnchainAssetOracle (either public or internal).
        return price;
    }
}
