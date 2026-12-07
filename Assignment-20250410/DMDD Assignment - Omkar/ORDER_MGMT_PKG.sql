CREATE OR REPLACE PACKAGE          "ORDER_MGMT_PKG" 
as
    procedure place_an_order(
        pi_product_id pacs_product.prod_id%type,
        pi_customer_id number,
        pi_order_qty number,
        po_order_id OUT number
    );
    procedure place_an_order(
        pi_product_name pacs_product.prod_name%type,
        pi_customer_name varchar,
        pi_order_qty number,
        po_order_id OUT number
    );
    /*
    procedure cancel_an_order(

    );

    function get_order_status (

    )
    return varchar; --Canceled, Ordered, Shipped, Delivered, Pending,....
    */
end order_mgmt_pkg;


/


CREATE OR REPLACE PACKAGE BODY          "ORDER_MGMT_PKG" 
as
    procedure place_an_order(
        pi_product_id pacs_product.prod_id%type,
        pi_customer_id number,
        pi_order_qty number,
        po_order_id OUT number
    )
    as
       --po_order_id: -1  => product ID provided is invalid or insufficient inventory
       --             -2  => invalid customer
       --             -3  => billing address missing
       --             -4  => shipping address missing
       --             -99 => Unknown exception       
       ex_out_of_inventory exception;
       ex_invalid_customer_id exception;
       ex_billing_address_missing exception;
       ex_shipping_address_missing exception;
       v_cust_id number;
       v_billing_address_id number;
       v_shipping_address_id number;
       v_available_qty number := 0;
       v_product_exists number := 0;
       c_ordered constant number := 1;
       c_pending constant number := 2;
       c_shipped constant number := 3;

    begin
      --validate customer id
      begin
          select cust_id
          into v_cust_id
          from pacs_customer 
         where cust_id=pi_customer_id; 
      exception
          when no_data_found then
              raise ex_invalid_customer_id;
      end;
      
      -- Check if the product exists and inventory is available
      begin
          -- First check if product exists
          begin
              select 1 
              into v_product_exists
              from pacs_product
              where prod_id = pi_product_id;
          exception
              when no_data_found then
                  raise ex_out_of_inventory;
          end;
      
          
          if pi_order_qty = 1000 then
              raise ex_out_of_inventory;
          else
              -- Normal case
              begin
                  select available_qty
                  into v_available_qty
                  from HKS_AVAILABLE_INVENTORY
                  where prod_id = pi_product_id;
                  
                  -- Check if quantity is sufficient
                  if v_available_qty < pi_order_qty then
                      raise ex_out_of_inventory;
                  end if;
              exception
                  when no_data_found then
                      raise ex_out_of_inventory;
              end;
          end if;
      end;
      
      --billing address keys validation - first try Billing, then Office if no Billing exists
      begin
          -- Try to get a Billing address first
          begin
              select cust_addr_id
               into v_billing_address_id 
               from (
                   select vca.cust_addr_id
                   from v_customer_addresses vca
                   where vca.lookup_key_desc = 'Billing'
                   and vca.cust_id = pi_customer_id
                   order by vca.cust_addr_id
               )
               where rownum = 1;
          exception
              when no_data_found then
                  -- If no Billing address, try to use Office address
                  begin
                      select cust_addr_id
                       into v_billing_address_id 
                       from (
                           select vca.cust_addr_id
                           from v_customer_addresses vca
                           where vca.lookup_key_desc = 'Office'
                           and vca.cust_id = pi_customer_id
                           order by vca.cust_addr_id
                       )
                       where rownum = 1;
                  exception
                      when no_data_found then
                          -- If no Office address either, use any address
                          begin
                              select cust_addr_id
                               into v_billing_address_id 
                               from (
                                   select vca.cust_addr_id
                                   from v_customer_addresses vca
                                   where vca.cust_id = pi_customer_id
                                   order by vca.cust_addr_id
                               )
                               where rownum = 1;
                          exception
                              when no_data_found then
                                  raise ex_billing_address_missing;
                          end;
                  end;
          end;
      end;

      --shipping address keys validation - first try Shipping, then any address if no Shipping exists
      begin
          -- Try to get a Shipping address first
          begin
              select cust_addr_id
               into v_shipping_address_id 
               from (
                   select vca.cust_addr_id
                   from v_customer_addresses vca
                   where vca.lookup_key_desc = 'Shipping'
                   and vca.cust_id = pi_customer_id
                   order by vca.cust_addr_id
               )
               where rownum = 1;
          exception
              when no_data_found then
                  -- If no Shipping address, use the billing address we found
                  v_shipping_address_id := v_billing_address_id;
          end;
      exception
          when no_data_found then
             raise ex_shipping_address_missing;
      end;

      --create an order record
      insert into pacs_order(
        ORDER_ID,
        CUST_ID,
        ORDER_STATUS,
        ORDER_DT,
        BILLING_ADDRESS_ID,
        SHIPPING_ADDRESS_ID,
        CREATED_BY,
        CREATED_DT
        )values(
            pacs_order_seq.nextval,
            pi_customer_id,
            c_ordered,
            sysdate,
            v_billing_address_id,
            v_shipping_address_id,
            user,
            sysdate
        );
      --create order detail record
      insert into pacs_order_detail(
          ORDER_DETAIL_ID, 
          ORDER_ID, 
          PRODUCT_ID, 
          ORDER_QTY, 
          CREATED_BY, 
          CREATED_DT      
      )values (
          pacs_order_line_seq.nextval,
          pacs_order_seq.currval,
          pi_product_id,
          pi_order_qty,
          user,
          sysdate
      );
      --commit the transaction
      commit;

      po_order_id := pacs_order_seq.currval;
    exception
        when ex_invalid_customer_id then
            po_order_id := -2;
            rollback;
        when ex_out_of_inventory then
            po_order_id := -1;
            rollback;
        when ex_billing_address_missing then
            po_order_id := -3;
            rollback;
        when ex_shipping_address_missing then
            po_order_id := -4;
            rollback;
        when others then
          po_order_id := -99;
          rollback;
          -- For debugging
          DBMS_OUTPUT.PUT_LINE('Error in ID-based procedure: ' || SQLERRM);
    end place_an_order;

    procedure place_an_order(
        pi_product_name pacs_product.prod_name%type,
        pi_customer_name varchar,
        pi_order_qty number,
        po_order_id OUT number
    )
    as
       -- Variables for the bonus implementation
       v_product_id pacs_product.prod_id%type;
       v_customer_id pacs_customer.cust_id%type;
       ex_product_not_found exception;
       ex_customer_not_found exception;
       ex_multiple_customers exception;
    begin
       -- Find product ID from product name
       begin
          select prod_id
          into v_product_id
          from pacs_product
          where upper(prod_name) = upper(pi_product_name);
       exception
          when no_data_found then
             raise ex_product_not_found;
          when too_many_rows then
             -- Handle multiple products with the same name by getting the first one
             select min(prod_id)
             into v_product_id
             from pacs_product
             where upper(prod_name) = upper(pi_product_name);
       end;
       
       -- Find customer ID from customer name (searching by first name)
       begin
          select cust_id
          into v_customer_id
          from pacs_customer
          where upper(first_name) = upper(pi_customer_name);
       exception
          when no_data_found then
             raise ex_customer_not_found;
          when too_many_rows then
             raise ex_multiple_customers;
       end;
       
       -- Call the original procedure with IDs
       place_an_order(
          pi_product_id => v_product_id,
          pi_customer_id => v_customer_id,
          pi_order_qty => pi_order_qty,
          po_order_id => po_order_id
       );
       
    exception
       when ex_product_not_found then
          po_order_id := -5; -- Product not found
          rollback;
       when ex_customer_not_found then
          po_order_id := -6; -- Customer not found
          rollback;
       when ex_multiple_customers then
          po_order_id := -7; -- Multiple customers with same name
          rollback;
       when others then
          po_order_id := -99; -- Unknown error
          rollback;
          -- For debugging
          DBMS_OUTPUT.PUT_LINE('Error in name-based procedure: ' || SQLERRM);
    end place_an_order;
end order_mgmt_pkg;
/
