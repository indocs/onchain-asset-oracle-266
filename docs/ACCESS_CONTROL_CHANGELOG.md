# Access Control Change (Incremental)

This document describes a small, safe incremental update to strengthen access control in the Onchain Asset Oracle codebase.

What changed
- Added a concise note about restricting sensitive state-changing actions to the contract owner (via existing Ownable integration).
- Encourages future changes to implement explicit access control checks on mutating functions in OnchainAssetOracle and extension contracts.

Rationale
- The repository already includes an Ownable.sol contract. This changelog reminds contributors to gate mutating operations with onlyOwner or equivalent modifiers to prevent unauthorized state changes.
- As the codebase evolves, new mutating methods should be wrapped with access control to be resilient against misuse.

How to apply in code (guidance for future PRs)
- For any function that changes oracle data or contract state, annotate with onlyOwner (or equivalent role-based modifier).
- If additional roles are introduced (e.g., dataFeedAdmin), implement a clear AccessControl pattern and tests.
- Update tests to verify access restrictions (e.g., non-owner calls revert).

Notes
- This document is intentionally lightweight and non-intrusive. It serves as a reminder and a place to track access-control related considerations for future changes.