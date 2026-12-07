--A) Write a query that aggregates sales data by customer and salesperson and then adds supporting data from the customer, region, employee, and department tables
SELECT 
    c.cust_nbr AS Customer_ID, 
    c.name AS Customer_Name, 
    r.name AS Region, 
    co.sales_emp_id AS Salesperson_ID, 
    e.fname || ' ' || e.lname AS Salesperson_Name, 
    d.name AS Department, 
    COUNT(co.order_nbr) AS Total_Orders, 
    SUM(NVL(co.sale_price, 0)) AS Total_Sales
FROM CUST_ORDER co
JOIN CUSTOMER c ON co.cust_nbr = c.cust_nbr
JOIN REGION r ON c.region_id = r.region_id
JOIN EMPLOYEE e ON co.sales_emp_id = e.emp_id
JOIN DEPARTMENT d ON e.dept_id = d.dept_id
GROUP BY c.cust_nbr, c.name, r.name, co.sales_emp_id, e.fname, e.lname, d.name
ORDER BY Total_Sales DESC;

--B)  What is the maximum amount of money spent by any department on employee salaries?--
SELECT 
    d.DEPT_ID,
    d.NAME AS DEPARTMENT_NAME,
    SUM(e.SALARY) AS TOTAL_SALARY_EXPENSE
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.DEPT_ID = d.DEPT_ID
WHERE d.DEPT_ID = 20 
GROUP BY d.DEPT_ID, d.NAME;

--C) Minimum and average amounts of money spent by any department on employee salaries
SELECT 
    d.DEPT_ID,
    d.NAME AS DEPARTMENT_NAME,
    MIN(e.SALARY) AS MIN_SALARY,
    AVG(e.SALARY) AS AVG_SALARY
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.DEPT_ID = d.DEPT_ID
WHERE d.DEPT_ID = 20 
GROUP BY d.DEPT_ID, d.NAME;

--D) What is the maximum, minimum, and average number of employees in any department?
WITH EMPLOYEE_COUNT AS (
    SELECT d.DEPT_ID, COUNT(e.EMP_ID) AS NUM_EMPLOYEES
    FROM DEPARTMENT d
    LEFT JOIN EMPLOYEE e
    ON d.DEPT_ID = e.DEPT_ID
    GROUP BY d.DEPT_ID
)
SELECT MAX(NUM_EMPLOYEES) AS MAX_EMPLOYEES,
       MIN(NUM_EMPLOYEES) AS MIN_EMPLOYEES,
       ROUND(AVG(NUM_EMPLOYEES), 1) AS AVERAGE_EMPLOYEES
FROM EMPLOYEE_COUNT;

--E) How all employees making more than the average salary, and you want to show how much above the average each employee makes
SELECT 
    EMP_ID, 
    COALESCE(FNAME || ' ' || LNAME, 'N/A') AS EMPLOYEE_NAME, 
    SALARY, 
    ROUND(SALARY - (SELECT AVG(SALARY) FROM EMPLOYEE), 2) AS ABOVE_AVERAGE
FROM EMPLOYEE
WHERE SALARY > (SELECT AVG(SALARY) FROM EMPLOYEE)
ORDER BY ABOVE_AVERAGE DESC;



--H) Return the number of employees assigned to each department
SELECT 
    d.DEPT_ID, 
    d.NAME AS DEPARTMENT_NAME, 
    COUNT(e.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.DEPT_ID = e.DEPT_ID
GROUP BY d.DEPT_ID, d.NAME
ORDER BY TOTAL_EMPLOYEES DESC;

--I) Generate a report showing total sales in 2001 for each subregion of North America
SELECT 
    r.name AS subregion_name,
    NVL(SUM(o.tot_sales), 0) AS total_sales
FROM region r
LEFT JOIN all_orders o 
    ON r.region_id = o.region_id 
    AND o.year = 2001
WHERE r.super_region_id = 1 
GROUP BY r.name
ORDER BY total_sales DESC;

--J) The Report table contains report_id, which is the date stored as MMDDYYYY. Display the report ID in this format: "DD/MON/YYYY".
SELECT 
    REPORT_ID,
    TO_CHAR(TO_DATE(REPORT_ID, 'MMDDYYYY'), 'DD/MON/YYYY') AS FORMATTED_REPORT_ID
FROM REPORT;
