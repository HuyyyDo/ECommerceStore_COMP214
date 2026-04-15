SET SERVEROUTPUT ON;
SET DEFINE OFF;

DECLARE
    v_rows NUMBER;
    v_order_id customer_orders.order_id%TYPE;
    v_user_id app_users.user_id%TYPE;
    v_payment_id payment_methods_lkp.payment_method_id%TYPE;
    v_status_paid order_status_lkp.status_id%TYPE;
    v_category_id product_categories.category_id%TYPE;
    v_product_id products.product_id%TYPE;
    v_order_total NUMBER(12,2);
    v_avg_rating NUMBER(4,2);
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- PROCEDURE: proc_apply_category_discount ---');
    SELECT category_id INTO v_category_id FROM product_categories WHERE category_name = 'Fitness';
    proc_apply_category_discount(
        p_category_id => v_category_id,
        p_discount_pct => 10,
        p_rows_updated => v_rows
    );
    DBMS_OUTPUT.PUT_LINE('Fitness products discounted: ' || v_rows);

    DBMS_OUTPUT.PUT_LINE('--- PROCEDURE: proc_restock_low_inventory ---');
    proc_restock_low_inventory(
        p_threshold => 20,
        p_restock_qty => 15,
        p_rows_updated => v_rows
    );
    DBMS_OUTPUT.PUT_LINE('Low-stock products restocked: ' || v_rows);

    DBMS_OUTPUT.PUT_LINE('--- PACKAGE: place_simple_order / set_order_status ---');
    SELECT user_id INTO v_user_id FROM app_users WHERE email = 'liam@htksa.com';
    SELECT payment_method_id INTO v_payment_id FROM payment_methods_lkp WHERE method_name = 'CARD';
    SELECT status_id INTO v_status_paid FROM order_status_lkp WHERE status_name = 'PAID';

    pkg_store_ops.place_simple_order(v_user_id, v_payment_id, v_order_id);
    DBMS_OUTPUT.PUT_LINE('New order created with ID: ' || v_order_id);

    SELECT product_id INTO v_product_id FROM products WHERE product_name = 'Sports Bottle';

    INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
    VALUES (
        v_order_id,
        v_product_id,
        2,
        (SELECT unit_price FROM products WHERE product_id = v_product_id),
        0
    );

    pkg_store_ops.set_order_status(v_order_id, v_status_paid);
    DBMS_OUTPUT.PUT_LINE('Order status changed to PAID (audit trigger fired).');

    DBMS_OUTPUT.PUT_LINE('--- FUNCTION: fn_order_total / pkg_store_ops.get_order_total ---');
    v_order_total := fn_order_total(v_order_id);
    DBMS_OUTPUT.PUT_LINE('fn_order_total = ' || TO_CHAR(v_order_total, '9999990.00'));

    v_order_total := pkg_store_ops.get_order_total(v_order_id);
    DBMS_OUTPUT.PUT_LINE('pkg_store_ops.get_order_total = ' || TO_CHAR(v_order_total, '9999990.00'));

    DBMS_OUTPUT.PUT_LINE('--- FUNCTION: fn_average_product_rating ---');
    v_avg_rating := fn_average_product_rating(v_product_id);
    DBMS_OUTPUT.PUT_LINE('Average rating for Sports Bottle = ' || TO_CHAR(v_avg_rating, '90.99'));

    DBMS_OUTPUT.PUT_LINE('--- PACKAGE FUNCTION: get_user_total_spend ---');
    v_order_total := pkg_store_ops.get_user_total_spend(v_user_id);
    DBMS_OUTPUT.PUT_LINE('Total spend for liam@htksa.com = ' || TO_CHAR(v_order_total, '9999990.00'));

    COMMIT;
END;
/

PROMPT ===== SAMPLE TABLE OUTPUTS =====

SELECT user_id, full_name, email, city
FROM app_users
ORDER BY user_id;

SELECT product_id, product_name, unit_price, stock_qty, sku
FROM products
ORDER BY product_id;

SELECT order_id, user_id, status_id, payment_method_id, order_total, created_at
FROM customer_orders
ORDER BY order_id;

SELECT audit_id, entity_name, entity_id, action_type, old_value, new_value, changed_at
FROM audit_log
ORDER BY audit_id;
