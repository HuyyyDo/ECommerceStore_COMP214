# ER Diagram - HTKSA Oracle Schema

```mermaid
erDiagram
    ROLES_LKP {
        NUMBER role_id PK
        VARCHAR2 role_name UK
    }

    PRODUCT_CATEGORIES {
        NUMBER category_id PK
        VARCHAR2 category_name UK
    }

    ORDER_STATUS_LKP {
        NUMBER status_id PK
        VARCHAR2 status_name UK
    }

    PAYMENT_METHODS_LKP {
        NUMBER payment_method_id PK
        VARCHAR2 method_name UK
    }

    APP_USERS {
        NUMBER user_id PK
        NUMBER role_id FK
        VARCHAR2 full_name
        VARCHAR2 email UK
        VARCHAR2 phone
        VARCHAR2 city
        DATE created_at
    }

    PRODUCTS {
        NUMBER product_id PK
        NUMBER category_id FK
        VARCHAR2 product_name
        VARCHAR2 description
        NUMBER unit_price
        NUMBER stock_qty
        VARCHAR2 sku UK
        DATE created_at
    }

    CUSTOMER_ORDERS {
        NUMBER order_id PK
        NUMBER user_id FK
        NUMBER status_id FK
        NUMBER payment_method_id FK
        NUMBER order_total
        DATE created_at
    }

    ORDER_ITEMS {
        NUMBER order_item_id PK
        NUMBER order_id FK
        NUMBER product_id FK
        NUMBER quantity
        NUMBER unit_price
        NUMBER line_total
    }

    PRODUCT_REVIEWS {
        NUMBER review_id PK
        NUMBER user_id FK
        NUMBER product_id FK
        NUMBER rating
        VARCHAR2 review_text
        DATE created_at
    }

    AUDIT_LOG {
        NUMBER audit_id PK
        VARCHAR2 entity_name
        NUMBER entity_id
        VARCHAR2 action_type
        VARCHAR2 old_value
        VARCHAR2 new_value
        VARCHAR2 changed_by
        DATE changed_at
    }

    ROLES_LKP ||--o{ APP_USERS : assigns
    PRODUCT_CATEGORIES ||--o{ PRODUCTS : classifies

    APP_USERS ||--o{ CUSTOMER_ORDERS : places
    ORDER_STATUS_LKP ||--o{ CUSTOMER_ORDERS : has_status
    PAYMENT_METHODS_LKP ||--o{ CUSTOMER_ORDERS : paid_with

    CUSTOMER_ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in

    APP_USERS ||--o{ PRODUCT_REVIEWS : writes
    PRODUCTS ||--o{ PRODUCT_REVIEWS : receives
```

## Notes

- `PRODUCT_REVIEWS` has a unique constraint on (`user_id`, `product_id`) to allow one review per user per product.
- `ORDER_ITEMS.order_id` has `ON DELETE CASCADE` from `CUSTOMER_ORDERS`.
- `AUDIT_LOG` is a generic audit table populated by triggers; it is intentionally not linked with strict foreign keys.
