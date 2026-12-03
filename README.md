# E-Commerce SQL Reporting & Data Troubleshooting

A small MySQL-oriented learning portfolio for business reporting and application-support investigations. It extends the four-table e-commerce schema used in SQL lessons, using synthetic customers, products, orders and order lines. It is not a production application or a real support engagement.

**Project status:** AI-assisted starter / reference implementation. The learner previously practised related JOIN, aggregation and subquery exercises; this expanded dataset, scripts, tests and documentation were generated with AI assistance. Independent review, execution on the learner's MySQL installation and explanation of the new scenarios are pending. Do not interpret this repository as evidence that the learner independently authored or validated every query.

## Scope

- 4 relational tables with primary and foreign keys; two customers deliberately share a name to test grouping by ID.
- 8 reporting queries using joins, aggregation, HAVING, scalar and multi-row subqueries, NOT EXISTS, correlated subqueries and derived tables.
- 5 simulated support scenarios (6 read-only queries) with evidence, possible causes and escalation notes.
- Baseline: 6 customers, 8 products, 7 orders and 11 line items. Optional incident seed adds 4 orders and 5 lines and changes one stock value.

## Run locally (MySQL 8.x)

Use an account permitted to create a **dedicated test database**. Do not use a production server. SQL targets MySQL 8.x; exact MySQL/MariaDB runtime compatibility is pending local verification.

1. Import `setup.sql` in phpMyAdmin / MySQL Workbench, **or** execute `database/01_create_tables.sql` and `database/02_seed_baseline.sql` in order. Do not run both setup methods. The scripts intentionally fail on an existing populated schema rather than silently overwriting it; no DROP is included. If `ecommerce_sql_lab` already exists, choose a fresh schema name consistently in all scripts or inspect it before proceeding.
2. Run the SQL files under `reports/` individually and compare with `examples/baseline/`. Run troubleshooting queries on the baseline first; only unsold products should appear.
3. Run `database/03_seed_incidents.sql` once, in the dedicated lab only. Run the queries under `troubleshooting/` again and compare with `examples/incidents/` and [incident notes](docs/incident_report.md).
4. Optional: run `database/04_reset_incidents.sql` to remove the known incident fixtures and restore the stock value. This reset assumes no unrelated edits to the fixture IDs.

CLI alternative (replace username; password is prompted):

```sh
mysql -u YOUR_USER -p < setup.sql
mysql -u YOUR_USER -p < reports/07_customer_order_statistics.sql
mysql -u YOUR_USER -p < database/03_seed_incidents.sql
mysql -u YOUR_USER -p < troubleshooting/02a_total_mismatch.sql
```

The scripts use lowercase table names consistently. In phpMyAdmin, if database creation is restricted, create an allowed test schema through the UI and adapt `CREATE DATABASE` / `USE` statements as necessary.

## Reports

| File | Business question |
|---|---|
| `01_inventory_summary.sql` | Which categories have at least two products and the highest inventory value? |
| `02_customer_order_counts.sql` | How many orders does each customer have, including zero? |
| `03_order_totals.sql` | What is the total merchandise value of each order? |
| `04_customer_category_spending.sql` | Which customer/category groups have spent at least 1,000? |
| `05_unsold_below_average.sql` | Which unsold products are priced below the overall average? |
| `06_display_customer_history.sql` | What are all orders of customers who have ordered Display products? |
| `07_customer_order_statistics.sql` | What are each customer's count, average, highest and lowest order values? |
| `08_above_category_average.sql` | Which products are priced above their own category average? |

## Troubleshooting

| Scenario | Query files |
|---|---|
| Missing order lines | `01_missing_order_items.sql` |
| Subtotal reconciliation and invalid line values | `02a_total_mismatch.sql`, `02b_invalid_line_values.sql` |
| Repeated product lines | `03_repeated_products.sql` |
| Negative stock | `04_negative_stock.sql` |
| Products without order history | `05_unsold_products.sql` |

See [ER diagram](docs/erd.md), [incident report](docs/incident_report.md), and [local review checklist](docs/local_review_th.md).

## Verification

`python3 tests/verify_sqlite.py` runs the reporting and diagnostic queries in an in-memory SQLite database, adapting only MySQL-specific setup and transaction statements. It checks fixed expected results, baseline versus incident detection, and reset behavior. It also exports the actual compatibility-test result sets as CSV when invoked with `--export`. SQLite is a compatibility smoke test, not a substitute for MySQL testing, especially for decimal precision, SQL modes, collations and engine behavior. No MySQL server was available in the generation environment. CSV files are not screenshots of MySQL.

## Assumptions and limitations

- All monetary values are THB merchandise subtotals; there are no taxes, discounts, delivery charges, payments, cancellations or status fields. “Purchased” means a matching order-item row exists; it does not prove payment or fulfilment.
- Business validation for stock, quantity, price and repeated products is deliberately relaxed to demonstrate detection. Primary and foreign keys remain enforced. A real schema would enforce applicable business constraints and use authorized correction workflows.
- Reports are designed for the clean baseline. Running them after incident seeding can produce unreliable business figures; do not use those figures as clean reports.
- The dataset is small, no performance benchmark or production recovery capability is claimed, and root causes are hypothetical.
