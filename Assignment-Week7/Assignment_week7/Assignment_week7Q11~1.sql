--customer-wise total spending and number of visits (Each order/sale done by a customer can be considered as a visit)
SELECT 
    s.customer_code,
    COUNT(s.sales_id) AS Number_of_Visits,  -- Each order is a visit
    SUM(m.price) AS Total_Spending
FROM sales s
JOIN menu m ON s.product_id = m.product_id
GROUP BY s.customer_code
ORDER BY Total_Spending DESC;

--For each customer, show the first item name and date on which such item was purchased
SELECT s.customer_code, 
       m.product_name AS first_item, 
       s.order_date AS first_purchase_date
FROM sales s
JOIN menu m ON s.product_id = m.product_id
WHERE s.order_date = (
    SELECT MIN(s2.order_date)
    FROM sales s2
    WHERE s2.customer_code = s.customer_code
)
ORDER BY s.customer_code;

--Top 5 Most Frequently Purchased item (Overall)
SELECT 
    m.product_name, 
    COUNT(s.sales_id) AS Total_Orders
FROM sales s
JOIN menu m ON s.product_id = m.product_id
GROUP BY m.product_name
ORDER BY Total_Orders DESC
FETCH FIRST 5 ROWS ONLY;

--Customer-wise, the most frequently purchased item
SELECT customer_code, product_name, Total_Orders
FROM (
    SELECT 
        s.customer_code,
        m.product_name,
        COUNT(s.sales_id) AS Total_Orders,
        RANK() OVER (PARTITION BY s.customer_code ORDER BY COUNT(s.sales_id) DESC) AS rnk
    FROM sales s
    JOIN menu m ON s.product_id = m.product_id
    GROUP BY s.customer_code, m.product_name
) ranked_items
WHERE rnk = 1;


--Customer-wise show the last item that was purchased before becoming a member
WITH LastPurchaseBeforeMembership AS (
    SELECT 
        s.customer_code,
        m.product_name,
        s.order_date,
        RANK() OVER (PARTITION BY s.customer_code ORDER BY s.order_date DESC) AS rnk
    FROM sales s
    JOIN menu m ON s.product_id = m.product_id
    JOIN members mem ON s.customer_code = mem.customer_code
    WHERE s.order_date < mem.date_of_join
)
SELECT customer_code, product_name, order_date
FROM LastPurchaseBeforeMembership
WHERE rnk = 1;
