# Change Log - Next Minor Update

This document outlines a small, incremental change planned for the next patch.

Overview
- Extend the Onchain Asset Oracle with a lightweight, non-breaking enhancement for future optional features.
- No changes to existing storage layout or public interfaces in this patch.
- Preparedness for adding asset whitelisting, batch queries, or per-asset pause controls in future iterations.

Rationale
- Keeps risk low by not touching Solidity contracts in this iteration.
- Establishes a clear path for adding optional features without requiring immediate contract migrations.

Upgrade Notes
- No contract changes means no migrations required for this update.
- If you plan to implement additional features, follow the guidelines in the next changelog entry to maintain backward compatibility.

Testing
- This change is documentation-only; corresponding test additions or contract changes will be introduced in subsequent patches and will be validated with existing tests and new unit tests.
