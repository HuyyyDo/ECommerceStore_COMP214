SET DEFINE OFF;

-- Safe drop section (ignore errors when objects do not exist).
BEGIN
    FOR t IN (
        SELECT table_name
        FROM user_tables
        WHERE table_name IN (
            'AUDIT_LOG',
            'PRODUCT_REVIEWS',
            'ORDER_ITEMS',
            'CUSTOMER_ORDERS',
            'PRODUCTS',
            'APP_USERS',
            'PAYMENT_METHODS_LKP',
            'ORDER_STATUS_LKP',
            'PRODUCT_CATEGORIES',
            'ROLES_LKP'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS PURGE';
    END LOOP;

    FOR s IN (
        SELECT sequence_name
        FROM user_sequences
        WHERE sequence_name IN (
            'SEQ_ROLE',
            'SEQ_CATEGORY',
            'SEQ_STATUS',
            'SEQ_PAYMENT_METHOD',
            'SEQ_USER',
            'SEQ_PRODUCT',
            'SEQ_ORDER',
            'SEQ_ORDER_ITEM',
            'SEQ_REVIEW',
            'SEQ_AUDIT',
            'SEQ_SKU'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP SEQUENCE ' || s.sequence_name;
    END LOOP;
END;
/

CREATE TABLE roles_lkp (
    role_id      NUMBER PRIMARY KEY,
    role_name    VARCHAR2(40) NOT NULL UNIQUE
);

CREATE TABLE product_categories (
    category_id    NUMBER PRIMARY KEY,
    category_name  VARCHAR2(80) NOT NULL UNIQUE
);

CREATE TABLE order_status_lkp (
    status_id      NUMBER PRIMARY KEY,
    status_name    VARCHAR2(30) NOT NULL UNIQUE
);

CREATE TABLE payment_methods_lkp (
    payment_method_id  NUMBER PRIMARY KEY,
    method_name        VARCHAR2(40) NOT NULL UNIQUE
);

CREATE TABLE app_users (
    user_id         NUMBER PRIMARY KEY,
    role_id         NUMBER NOT NULL,
    full_name       VARCHAR2(120) NOT NULL,
    email           VARCHAR2(120) NOT NULL UNIQUE,
    phone           VARCHAR2(25),
    city            VARCHAR2(80),
    created_at      DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_user_role
        FOREIGN KEY (role_id) REFERENCES roles_lkp(role_id)
);

CREATE TABLE products (
    product_id      NUMBER PRIMARY KEY,
    category_id     NUMBER NOT NULL,
    product_name    VARCHAR2(140) NOT NULL,
    description     VARCHAR2(500),
    unit_price      NUMBER(10,2) NOT NULL,
    stock_qty       NUMBER DEFAULT 0 NOT NULL,
    sku             VARCHAR2(30) UNIQUE,
    created_at      DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id) REFERENCES product_categories(category_id),
    CONSTRAINT chk_product_price CHECK (unit_price > 0),
    CONSTRAINT chk_stock_qty CHECK (stock_qty >= 0)
);

CREATE TABLE customer_orders (
    order_id            NUMBER PRIMARY KEY,
    user_id             NUMBER NOT NULL,
    status_id           NUMBER NOT NULL,
    payment_method_id   NUMBER NOT NULL,
    order_total         NUMBER(12,2) DEFAULT 0 NOT NULL,
    created_at          DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_order_user
        FOREIGN KEY (user_id) REFERENCES app_users(user_id),
    CONSTRAINT fk_order_status
        FOREIGN KEY (status_id) REFERENCES order_status_lkp(status_id),
    CONSTRAINT fk_order_payment
        FOREIGN KEY (payment_method_id) REFERENCES payment_methods_lkp(payment_method_id)
);

CREATE TABLE order_items (
    order_item_id     NUMBER PRIMARY KEY,
    order_id          NUMBER NOT NULL,
    product_id        NUMBER NOT NULL,
    quantity          NUMBER NOT NULL,
    unit_price        NUMBER(10,2) NOT NULL,
    line_total        NUMBER(12,2) NOT NULL,
    CONSTRAINT fk_item_order
        FOREIGN KEY (order_id) REFERENCES customer_orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price > 0),
    CONSTRAINT chk_line_total CHECK (line_total >= 0)
);

CREATE TABLE product_reviews (
    review_id        NUMBER PRIMARY KEY,
    user_id          NUMBER NOT NULL,
    product_id       NUMBER NOT NULL,
    rating           NUMBER NOT NULL,
    review_text      VARCHAR2(1000),
    created_at       DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_review_user
        FOREIGN KEY (user_id) REFERENCES app_users(user_id),
    CONSTRAINT fk_review_product
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT uq_review_per_user UNIQUE (user_id, product_id),
    CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5)
);

CREATE TABLE audit_log (
    audit_id         NUMBER PRIMARY KEY,
    entity_name      VARCHAR2(50) NOT NULL,
    entity_id        NUMBER,
    action_type      VARCHAR2(30) NOT NULL,
    old_value        VARCHAR2(2000),
    new_value        VARCHAR2(2000),
    changed_by       VARCHAR2(120) DEFAULT USER NOT NULL,
    changed_at       DATE DEFAULT SYSDATE NOT NULL
);

CREATE SEQUENCE seq_role START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_category START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_status START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_payment_method START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_user START WITH 1001 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_product START WITH 2001 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_order START WITH 3001 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_order_item START WITH 4001 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_review START WITH 5001 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_audit START WITH 6001 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_sku START WITH 900001 INCREMENT BY 1 NOCACHE;

CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_orders_user_created ON customer_orders(user_id, created_at);
CREATE INDEX idx_reviews_product_rating ON product_reviews(product_id, rating);

CREATE OR REPLACE TRIGGER trg_app_users_bi
BEFORE INSERT ON app_users
FOR EACH ROW
BEGIN
    IF :NEW.user_id IS NULL THEN
        :NEW.user_id := seq_user.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_products_bi
BEFORE INSERT ON products
FOR EACH ROW
BEGIN
    IF :NEW.product_id IS NULL THEN
        :NEW.product_id := seq_product.NEXTVAL;
    END IF;

    IF :NEW.sku IS NULL THEN
        :NEW.sku := 'SKU-' || TO_CHAR(seq_sku.NEXTVAL);
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_customer_orders_bi
BEFORE INSERT ON customer_orders
FOR EACH ROW
BEGIN
    IF :NEW.order_id IS NULL THEN
        :NEW.order_id := seq_order.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_order_items_bi
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    IF :NEW.order_item_id IS NULL THEN
        :NEW.order_item_id := seq_order_item.NEXTVAL;
    END IF;

    :NEW.line_total := :NEW.quantity * :NEW.unit_price;
END;
/

CREATE OR REPLACE TRIGGER trg_order_items_bu
BEFORE UPDATE OF quantity, unit_price ON order_items
FOR EACH ROW
BEGIN
    :NEW.line_total := :NEW.quantity * :NEW.unit_price;
END;
/

CREATE OR REPLACE TRIGGER trg_reviews_bi
BEFORE INSERT ON product_reviews
FOR EACH ROW
BEGIN
    IF :NEW.review_id IS NULL THEN
        :NEW.review_id := seq_review.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_order_items_aiu
AFTER INSERT OR UPDATE ON order_items
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        UPDATE customer_orders
        SET order_total = NVL(order_total, 0) + NVL(:NEW.line_total, 0)
        WHERE order_id = :NEW.order_id;
    ELSIF UPDATING THEN
        UPDATE customer_orders
        SET order_total = NVL(order_total, 0) + (NVL(:NEW.line_total, 0) - NVL(:OLD.line_total, 0))
        WHERE order_id = :NEW.order_id;

        IF :OLD.order_id <> :NEW.order_id THEN
            UPDATE customer_orders
            SET order_total = NVL(order_total, 0) - NVL(:OLD.line_total, 0)
            WHERE order_id = :OLD.order_id;
        END IF;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_order_items_ad
AFTER DELETE ON order_items
FOR EACH ROW
BEGIN
    UPDATE customer_orders
    SET order_total = NVL(order_total, 0) - NVL(:OLD.line_total, 0)
    WHERE order_id = :OLD.order_id;
END;
/

CREATE OR REPLACE TRIGGER trg_orders_status_audit
AFTER UPDATE OF status_id ON customer_orders
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (
        audit_id,
        entity_name,
        entity_id,
        action_type,
        old_value,
        new_value,
        changed_by,
        changed_at
    )
    VALUES (
        seq_audit.NEXTVAL,
        'CUSTOMER_ORDERS',
        :NEW.order_id,
        'STATUS_CHANGE',
        TO_CHAR(:OLD.status_id),
        TO_CHAR(:NEW.status_id),
        USER,
        SYSDATE
    );
END;
/
