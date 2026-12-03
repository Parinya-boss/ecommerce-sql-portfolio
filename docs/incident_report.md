# Simulated incident reports

These are training scenarios, not real customer incidents. Expected evidence below is from the seeded fixtures. See `examples/` for compatibility-test output. Each case is a read-only investigation; no production updates or resolution claims.

| Ticket | Reported symptom | Evidence after incident seed | Possible cause (not confirmed) | Next action / escalation |
|---|---|---|---|---|
| IT-001 | Order detail is empty | Order 108 has no items | Incomplete checkout, draft order or failed item write | Confirm intended order lifecycle; request time/request ID and relevant API logs; escalate to application team if finalized order lacks lines |
| IT-002 | Order subtotal looks wrong | Order 109: recorded 1000, calculated 800, difference 200; order 110: recorded 0, calculated -650, difference 650; item 13 quantity 0, item 14 price -650 | Stale subtotal, validation or transaction defect; price rule may differ in a real system | Validate rules and compare request payload, logs and source records; escalate to backend team; do not overwrite amounts |
| IT-003 | Product may appear twice | Order 111, product 2, two lines, quantity 2 | Legitimate split lines, retry or duplicate insert | Check line identifiers, request IDs and business rules before declaring a duplicate; escalate if unintended |
| IT-004 | Inventory is negative | Product 2 (Mouse), stock -3 | Overselling, stock adjustment or concurrency issue | Compare movement history and reservations if available; escalate to inventory team; this lab has no ledger |
| IT-005 | Marketing asks which products have never sold | Products 4, 5, 8 have no matching order items | May be new, unavailable or low demand | Send results to marketing; validate product launch dates and sales status if available; not a defect by itself |

## Example handoff: IT-002

- **Environment:** isolated lab with synthetic data; query `troubleshooting/02a_total_mismatch.sql` and `02b_invalid_line_values.sql`.
- **Observed:** order 109 differs by 200; order 110 contains invalid line values and differs by 650.
- **Expected:** recorded merchandise subtotal equals the sum of quantity × historic unit price; quantities positive and price nonnegative in this lab.
- **Impact:** affected subtotals are unreliable. No real customers or financial impact in this exercise.
- **Requested follow-up:** reproduce checkout, review validation and transaction boundaries, identify cause, obtain authorization before any correction, and retest.
- **Status:** detected in synthetic fixtures; root cause and corrective action are not verified.

Real support work also requires access authorization, privacy-safe evidence, ticket tracking, and confirmation from the relevant system owner. Never send raw personal data or credentials to an unauthorized recipient.
