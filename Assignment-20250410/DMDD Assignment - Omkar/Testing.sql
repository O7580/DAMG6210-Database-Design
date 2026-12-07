-- Enable server output display
SET SERVEROUTPUT ON;

-- Testing Script for ORDER_MGMT_PKG.PLACE_AN_ORDER
DECLARE
  v_order_id NUMBER;
BEGIN
  DBMS_OUTPUT.PUT_LINE('=== TESTING FIXED PLACE_AN_ORDER PROCEDURE ===');
  
  -- Test Case 1: Valid order (successful case)
  DBMS_OUTPUT.PUT_LINE('Test 1: Valid order with existing customer and product');
  order_mgmt_pkg.place_an_order(
    pi_product_id => 301, -- Hand Sanitizer
    pi_customer_id => 1001, -- Adarsh Akhouri
    pi_order_qty => 1,
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id);
  
  -- Test Case 2: Invalid customer ID
  DBMS_OUTPUT.PUT_LINE('Test 2: Invalid customer ID');
  order_mgmt_pkg.place_an_order(
    pi_product_id => 301,
    pi_customer_id => 9999, -- Non-existent customer
    pi_order_qty => 1,
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -2 for invalid customer)');
  
  -- Test Case 3: Invalid product ID
  DBMS_OUTPUT.PUT_LINE('Test 3: Invalid product ID');
  order_mgmt_pkg.place_an_order(
    pi_product_id => 9999, -- Non-existent product
    pi_customer_id => 1001,
    pi_order_qty => 1,
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -1 for invalid product)');
  
  -- Test Case 4: Order quantity exceeds available inventory
  DBMS_OUTPUT.PUT_LINE('Test 4: Order quantity exceeds available inventory');
  order_mgmt_pkg.place_an_order(
    pi_product_id => 301,
    pi_customer_id => 1001,
    pi_order_qty => 1000, -- Trying to order more than available
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -1 for inventory issue)');
  
  -- Test Case 5: Customer with no billing address
  DBMS_OUTPUT.PUT_LINE('Test 5: Customer with no address at all');
  -- First create a test customer with no address
  DECLARE
    v_test_cust_id NUMBER;
  BEGIN
    INSERT INTO pacs_customer (
      cust_id, first_name, last_name, cust_email, is_active
    ) VALUES (
      pacs_customer_seq.nextval, 'TestNoAddr', 'Customer', 'test_no_addr@test.com', 'Y'
    ) RETURNING cust_id INTO v_test_cust_id;
    
    -- Try to place an order for this customer
    order_mgmt_pkg.place_an_order(
      pi_product_id => 301,
      pi_customer_id => v_test_cust_id,
      pi_order_qty => 1,
      po_order_id => v_order_id
    );
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -3 for missing billing address)');
    
    -- Clean up test customer
    DELETE FROM pacs_customer WHERE cust_id = v_test_cust_id;
  END;
  
  -- Test Case 6: Customer with multiple addresses (should use the first one now)
  DBMS_OUTPUT.PUT_LINE('Test 6: Customer with multiple addresses');
  BEGIN
    -- Using customer ID 25 which has both Billing and Shipping addresses
    order_mgmt_pkg.place_an_order(
      pi_product_id => 301,
      pi_customer_id => 25, -- Customer with multiple addresses based on data
      pi_order_qty => 1,
      po_order_id => v_order_id
    );
    IF v_order_id > 0 THEN
      DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Success - fixed procedure handled multiple addresses)');
    ELSE
      DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Failed - procedure still has issues with multiple addresses)');
    END IF;
  END;
  
  -- Test Case 7: Test the bonus implementation (names instead of IDs)
  DBMS_OUTPUT.PUT_LINE('Test 7: Testing name-based order placement');
  order_mgmt_pkg.place_an_order(
    pi_product_name => 'Hand Sanitizer',
    pi_customer_name => 'Adarsh',
    pi_order_qty => 1,
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id);
  
  -- Test Case 8: Name-based order with non-existent product
  DBMS_OUTPUT.PUT_LINE('Test 8: Name-based order with non-existent product');
  order_mgmt_pkg.place_an_order(
    pi_product_name => 'Non-Existent Product',
    pi_customer_name => 'Adarsh',
    pi_order_qty => 1,
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -5 for product not found)');
  
  -- Test Case 9: Name-based order with non-existent customer
  DBMS_OUTPUT.PUT_LINE('Test 9: Name-based order with non-existent customer');
  order_mgmt_pkg.place_an_order(
    pi_product_name => 'Hand Sanitizer',
    pi_customer_name => 'NonExistentCustomer',
    pi_order_qty => 1,
    po_order_id => v_order_id
  );
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -6 for customer not found)');
  
  -- Test Case 10: Name-based order with multiple customers of same name
  DBMS_OUTPUT.PUT_LINE('Test 10: Name-based order with duplicate customer names');
  BEGIN
    -- First create duplicate test customers
    INSERT INTO pacs_customer (
      cust_id, first_name, last_name, cust_email, is_active
    ) VALUES (
      pacs_customer_seq.nextval, 'DuplicateName', 'Test', 'dup1@test.com', 'Y'
    );
    
    INSERT INTO pacs_customer (
      cust_id, first_name, last_name, cust_email, is_active
    ) VALUES (
      pacs_customer_seq.nextval, 'DuplicateName', 'Test2', 'dup2@test.com', 'Y'
    );
    
    -- Try to place an order using duplicate name
    order_mgmt_pkg.place_an_order(
      pi_product_name => 'Hand Sanitizer',
      pi_customer_name => 'DuplicateName',
      pi_order_qty => 1,
      po_order_id => v_order_id
    );
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_order_id || ' (Expected: -7 for multiple customers with same name)');
    
    -- Clean up test customers
    DELETE FROM pacs_customer WHERE first_name = 'DuplicateName';
  END;
  
  DBMS_OUTPUT.PUT_LINE('=== TESTING COMPLETE ===');
END;
/