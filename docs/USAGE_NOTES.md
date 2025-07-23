# Onchain Asset Oracle - Quick Usage Notes

This repository contains a Solidity-based oracle system that exposes on-chain asset values with access control. The main contracts are:

- contracts/OnchainAssetOracle.sol
- contracts/OnchainAssetOracleExtensions.sol
- contracts/OnchainAssetOraclePausable.sol
- contracts/Ownable.sol

Key things to know:

- Only accounts with the appropriate role can update asset values.
- The system can be paused via OnchainAssetOraclePausable to halt updates in case of emergencies.
- Hardhat scripts (scripts/deploy.ts, scripts/deploy_local.ts, scripts/deploy_local_improvement.ts) help you deploy to test or local networks.

Recommended quick-start:

1. Run a local node: npm run start-local (or use hardhat node manually).
2. Deploy: npm run deploy_local
3. Interact using the test suite or a small script that calls updateAsset and readAssetValue.

Note:
- Tests are located in test/*.test.ts and verify access control, events, and basic logic.
- If you extend functionality, consider adding corresponding unit tests to cover new paths (e.g., pausable state transitions or new access roles).
