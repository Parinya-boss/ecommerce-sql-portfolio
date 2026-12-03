"""Compatibility smoke test, not a real MySQL integration test."""
import argparse
import csv
import re
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def sql(path):
    content = path.read_text(encoding='utf-8')
    content = re.sub(r'(?im)^CREATE DATABASE IF NOT EXISTS[^;]*;\s*', '', content)
    content = re.sub(r'(?im)^USE ecommerce_sql_lab;\s*', '', content)
    return content.replace('START TRANSACTION;', 'BEGIN TRANSACTION;')

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--export', action='store_true')
    args = parser.parse_args()
    db = sqlite3.connect(':memory:')
    db.execute('PRAGMA foreign_keys = ON')
    def execute(name):
        db.executescript(sql(ROOT / 'database' / name))
    def check(folder, filename, expected, stage):
        cur = db.execute(sql(ROOT / folder / (filename + '.sql')))
        actual = cur.fetchall()
        assert actual == expected, f'{stage}/{filename}: {actual!r} != {expected!r}'
        if args.export:
            path = ROOT / 'examples' / stage / (filename + '.csv')
            path.parent.mkdir(parents=True, exist_ok=True)
            with path.open('w', newline='', encoding='utf-8') as f:
                writer = csv.writer(f)
                writer.writerow([col[0] for col in cur.description])
                writer.writerows(actual)
        print(f'PASS {stage}/{filename}: {len(actual)} row(s)')
    execute('01_create_tables.sql')
    execute('02_seed_baseline.sql')
    assert [db.execute('SELECT COUNT(*) FROM ' + t).fetchone()[0] for t in ('customers','products','orders','order_items')] == [6,8,7,11]
    # Verify the FK actually rejects an invalid customer.
    try:
        db.execute("INSERT INTO orders VALUES (999,999,'2026-01-01',0)")
    except sqlite3.IntegrityError:
        db.rollback()
    else:
        raise AssertionError('Expected foreign key failure')
    report_expected = {
        '01_inventory_summary': [('Accessories',4,182,56300),('Multimedia',3,23,32400)],
        '02_customer_order_counts': [(1,'John',2),(4,'Nina',2),(6,'John',1),(2,'May',1),(5,'Sam',1),(3,'Peter',0)],
        '03_order_totals': [(107,'Nina',6300),(102,'John',4500),(103,'May',2500),(101,'John',1950),(104,'Nina',1450),(105,'Sam',800),(106,'John',350)],
        '04_customer_category_spending': [(1,'John','Display',1,4500),(4,'Nina','Display',1,4500),(1,'John','Accessories',3,1950),(2,'May','Multimedia',1,1800),(4,'Nina','Multimedia',1,1800),(4,'Nina','Accessories',2,1450)],
        '05_unsold_below_average': [(5,'USB Cable','Accessories',150),(8,'Speaker','Multimedia',900),(4,'Headphone','Multimedia',1200)],
        '06_display_customer_history': [(4,'Nina',107,'2026-02-15'),(4,'Nina',104,'2026-02-01'),(1,'John',102,'2026-01-15'),(1,'John',101,'2026-01-10')],
        '07_customer_order_statistics': [(4,'Nina',2,3875,6300,1450),(1,'John',2,3225,4500,1950),(2,'May',1,2500,2500,2500),(5,'Sam',1,800,800,800),(6,'John',1,350,350,350)],
        '08_above_category_average': [(6,'Webcam','Multimedia',1800),(1,'Keyboard','Accessories',800),(7,'Laptop Stand','Accessories',650)],
    }
    unsold = [(4,'Headphone','Multimedia',15),(5,'USB Cable','Accessories',100),(8,'Speaker','Multimedia',0)]
    incident_expected = {
        '01_missing_order_items': [(108,2,'2026-03-01',0)],
        '02a_total_mismatch': [(109,1000,800,200),(110,0,-650,650)],
        '02b_invalid_line_values': [(13,110,2,0,350),(14,110,7,1,-650)],
        '03_repeated_products': [(111,2,2,2)],
        '04_negative_stock': [(2,'Mouse',-3)],
        '05_unsold_products': unsold,
    }
    for filename, expected in report_expected.items():
        check('reports', filename, expected, 'baseline')
    for filename in incident_expected:
        check('troubleshooting', filename, unsold if filename == '05_unsold_products' else [], 'baseline')
    execute('03_seed_incidents.sql')
    assert [db.execute('SELECT COUNT(*) FROM ' + t).fetchone()[0] for t in ('orders','order_items')] == [11,16]
    for filename, expected in incident_expected.items():
        check('troubleshooting', filename, expected, 'incidents')
    execute('04_reset_incidents.sql')
    for filename, expected in report_expected.items():
        check('reports', filename, expected, 'reset')
    for filename in incident_expected:
        check('troubleshooting', filename, unsold if filename == '05_unsold_products' else [], 'reset')
    assert db.execute('PRAGMA foreign_key_check').fetchall() == []
    print('PASS: 34 result-set checks, fixture row counts, foreign key rejection and reset. SQLite only.')
    db.close()

if __name__ == '__main__':
    main()
