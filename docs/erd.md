# Entity relationship diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : references
    CUSTOMERS {
        int customer_id PK
        varchar customer_name
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        date order_date
        decimal recorded_total
    }
    PRODUCTS {
        int product_id PK
        varchar product_name
        varchar category
        decimal price
        int stock
    }
    ORDER_ITEMS {
        int item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }
```

`orders.recorded_total` is the recorded merchandise subtotal, not a payment or invoice amount. `order_items.unit_price` is the historic selling price, while `products.price` is the current catalogue price. `products.stock` is a current snapshot, not a movement ledger. Customer names need not be unique. All rows are synthetic.
