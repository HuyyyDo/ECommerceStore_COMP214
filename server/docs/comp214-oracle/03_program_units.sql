SET DEFINE OFF;

CREATE OR REPLACE FUNCTION fn_order_total(
    p_order_id IN customer_orders.order_id%TYPE
) RETURN NUMBER
IS
    v_total NUMBER(12,2);
BEGIN
    SELECT NVL(SUM(line_total), 0)
    INTO v_total
    FROM order_items
    WHERE order_id = p_order_id;

    RETURN v_total;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20011, 'fn_order_total failed: ' || SQLERRM);
END;
/

CREATE OR REPLACE FUNCTION fn_average_product_rating(
    p_product_id IN products.product_id%TYPE
) RETURN NUMBER
IS
    v_avg_rating NUMBER(4,2);
BEGIN
    SELECT NVL(AVG(rating), 0)
    INTO v_avg_rating
    FROM product_reviews
    WHERE product_id = p_product_id;

    RETURN v_avg_rating;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20012, 'fn_average_product_rating failed: ' || SQLERRM);
END;
/

CREATE OR REPLACE PROCEDURE proc_apply_category_discount(
    p_category_id   IN products.category_id%TYPE,
    p_discount_pct  IN NUMBER,
    p_rows_updated  OUT NUMBER
)
IS
    CURSOR c_products IS
        SELECT product_id, unit_price
        FROM products
        WHERE category_id = p_category_id
        FOR UPDATE;
BEGIN
    p_rows_updated := 0;

    IF p_discount_pct <= 0 OR p_discount_pct >= 100 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Discount must be between 0 and 100.');
    END IF;

    FOR r IN c_products LOOP
        UPDATE products
        SET unit_price = ROUND(r.unit_price * (1 - p_discount_pct / 100), 2)
        WHERE CURRENT OF c_products;

        p_rows_updated := p_rows_updated + 1;
    END LOOP;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20022, 'proc_apply_category_discount failed: ' || SQLERRM);
END;
/

CREATE OR REPLACE PROCEDURE proc_restock_low_inventory(
    p_threshold      IN products.stock_qty%TYPE,
    p_restock_qty    IN products.stock_qty%TYPE,
    p_rows_updated   OUT NUMBER
)
IS
    CURSOR c_low_stock IS
        SELECT product_id
        FROM products
        WHERE stock_qty < p_threshold
        FOR UPDATE;
BEGIN
    p_rows_updated := 0;

    IF p_threshold < 0 OR p_restock_qty <= 0 THEN
        RAISE_APPLICATION_ERROR(-20031, 'Threshold/restock values are invalid.');
    END IF;

    FOR r IN c_low_stock LOOP
        UPDATE products
        SET stock_qty = stock_qty + p_restock_qty
        WHERE CURRENT OF c_low_stock;

        p_rows_updated := p_rows_updated + 1;
    END LOOP;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20032, 'proc_restock_low_inventory failed: ' || SQLERRM);
END;
/

CREATE OR REPLACE PACKAGE pkg_store_ops AS
    g_tax_rate CONSTANT NUMBER := 0.13;

    PROCEDURE place_simple_order(
        p_user_id            IN customer_orders.user_id%TYPE,
        p_payment_method_id  IN customer_orders.payment_method_id%TYPE,
        p_order_id           OUT customer_orders.order_id%TYPE
    );

    PROCEDURE set_order_status(
        p_order_id   IN customer_orders.order_id%TYPE,
        p_status_id  IN customer_orders.status_id%TYPE
    );

    FUNCTION get_order_total(
        p_order_id IN customer_orders.order_id%TYPE
    ) RETURN NUMBER;

    FUNCTION get_user_total_spend(
        p_user_id IN customer_orders.user_id%TYPE
    ) RETURN NUMBER;
END pkg_store_ops;
/

CREATE OR REPLACE PACKAGE BODY pkg_store_ops AS
    g_call_count NUMBER := 0;

    PROCEDURE log_pkg_call(p_action IN VARCHAR2) IS
    BEGIN
        g_call_count := g_call_count + 1;

        INSERT INTO audit_log (
            audit_id,
            entity_name,
            entity_id,
            action_type,
            old_value,
            new_value,
            changed_by,
            changed_at
        ) VALUES (
            seq_audit.NEXTVAL,
            'PKG_STORE_OPS',
            g_call_count,
            p_action,
            NULL,
            'CALL#' || TO_CHAR(g_call_count),
            USER,
            SYSDATE
        );
    END log_pkg_call;

    PROCEDURE place_simple_order(
        p_user_id            IN customer_orders.user_id%TYPE,
        p_payment_method_id  IN customer_orders.payment_method_id%TYPE,
        p_order_id           OUT customer_orders.order_id%TYPE
    ) IS
        v_pending_status_id order_status_lkp.status_id%TYPE;
    BEGIN
        SELECT status_id
        INTO v_pending_status_id
        FROM order_status_lkp
        WHERE status_name = 'PENDING';

        INSERT INTO customer_orders (
            user_id,
            status_id,
            payment_method_id,
            order_total
        ) VALUES (
            p_user_id,
            v_pending_status_id,
            p_payment_method_id,
            0
        )
        RETURNING order_id INTO p_order_id;

        log_pkg_call('PLACE_SIMPLE_ORDER');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20041, 'PENDING status not found.');
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20042, 'place_simple_order failed: ' || SQLERRM);
    END place_simple_order;

    PROCEDURE set_order_status(
        p_order_id   IN customer_orders.order_id%TYPE,
        p_status_id  IN customer_orders.status_id%TYPE
    ) IS
        v_order customer_orders%ROWTYPE;
    BEGIN
        SELECT *
        INTO v_order
        FROM customer_orders
        WHERE order_id = p_order_id;

        UPDATE customer_orders
        SET status_id = p_status_id
        WHERE order_id = p_order_id;

        log_pkg_call('SET_ORDER_STATUS');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20043, 'Order not found for status update.');
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20044, 'set_order_status failed: ' || SQLERRM);
    END set_order_status;

    FUNCTION get_order_total(
        p_order_id IN customer_orders.order_id%TYPE
    ) RETURN NUMBER
    IS
        v_total NUMBER(12,2);
    BEGIN
        v_total := fn_order_total(p_order_id);
        log_pkg_call('GET_ORDER_TOTAL');
        RETURN v_total;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20045, 'get_order_total failed: ' || SQLERRM);
    END get_order_total;

    FUNCTION get_user_total_spend(
        p_user_id IN customer_orders.user_id%TYPE
    ) RETURN NUMBER
    IS
        v_total_spend NUMBER(12,2);
    BEGIN
        SELECT NVL(SUM(order_total), 0)
        INTO v_total_spend
        FROM customer_orders
        WHERE user_id = p_user_id;

        log_pkg_call('GET_USER_TOTAL_SPEND');
        RETURN v_total_spend;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20046, 'get_user_total_spend failed: ' || SQLERRM);
    END get_user_total_spend;
END pkg_store_ops;
/
