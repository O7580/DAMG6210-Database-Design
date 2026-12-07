--Determine the structure of the DEPARTMENTS and EMPLOYEES table (Display the structure of these two tables)
DESCRIBE DEPARTMENTS;
DESCRIBE EMPLOYEES;

--The HR department wants a query to display each employee's last name, job ID, hire date, and employee ID, with the employee ID appearing first. Provide an alias STARTDATE for the HIRE_DATE column.
SELECT employee_id, last_name, job_id, hire_date AS STARTDATE
FROM employees;

--The HR department wants a query to display all unique job IDs from the EMPLOYEES table (Hint: use the DISTINCT keyword)
SELECT DISTINCT job_id
FROM employees;

--The HR department wants more descriptive column headings for a report on employees. I expected to see the below columns from the Employees table with appropriate aliases.  Column EMPLOYEE_ID as Emp #, FIRST_NAME as Employee First Name, JOB_ID as Job, and HIRE_DATE as Hire Date, respectively
SELECT EMPLOYEE_ID AS "Emp #", FIRST_NAME AS "Employee First Name", JOB_ID AS "Job",HIRE_DATE AS "Hire Date"
FROM employees;

--The HR department has requested a report of all employees and their job IDs. Display the last name concatenated with the job ID (separated by a comma and space) and name the column Employee and Title.(Hint use 2 pipe "||" symbols to concatenate strings example: select first_name||','||last_name from employees; this query will combine 2 strings)
SELECT LAST_NAME || ',' || JOB_ID AS "Employee and Title"
from employees;

--create a query to display all the data from that table. Separate each column output by a comma. Name the column title THE_OUTPUT.
SELECT EMPLOYEE_ID || ',' || FIRST_NAME || ',' || LAST_NAME || ',' || JOB_ID || ',' || HIRE_DATE || ',' || JOB_ID || ',' || SALARY || ',' || COMMISSION_PCT || ',' || MANAGER_ID || ',' || DEPARTMENT_ID AS THE_OUTPUT
FROM employees;

--Generate a report that displays the last name and salary of employees who earn more than $12,000.
SELECT LAST_NAME, SALARY
FROM employees
where salary>12000;

--Create a report that displays the last name and department number for employee number 176
SELECT LAST_NAME,DEPARTMENT_ID
FROM employees
where EMPLOYEE_ID='176'

--Display the last name and salary for any employee whose salary is not in the range of $5,000 to $12,000
SELECT LAST_NAME ,SALARY
FROM employees
where SALARY NOT BETWEEN 5000 AND 12000;

--Display the last name, job ID, and hire date for employees with Matos and Taylor's last names. Order the query in ascending order by the hire date
SELECT LAST_NAME,JOB_ID,HIRE_DATE
FROM employees
where LAST_NAME IN('Matos','Taylor')
order by HIRE_DATE ASC;

--Display the last name and department ID of all employees in departments 20 or 50 in ascending alphabetical order by name
SELECT LAST_NAME,DEPARTMENT_ID
FROM employees
WHERE DEPARTMENT_id IN('20','50')
ORDER BY LAST_NAME ASC;

--Display the last name and salary of employees who earn between $5,000 and $12,000 and are in departments 20 or 50. Label the columns Employee and Monthly Salary, respectively.
SELECT LAST_NAME AS "Employee",SALARY as "Monthly Salary"
FROM employees
WHERE SALARY BETWEEN 5000 AND 12000
AND department_id IN (20,50);

--The HR department needs a report that displays the last name and hire date for all employees who were hired in 1994
--Hint: Use function to_Char(hire_Date,'YYYY') to extract year from hire date
SELECT LAST_NAME,HIRE_DATE
FROM employees
WHERE TO_CHAR(hire_date, 'YYYY')='1994';

--Create a report to display the last name and job title of all employees who do not have a manager.
SELECT LAST_NAME, JOB_ID
FROM employees
where manager_id IS NULL;

--Create a report to display the last name, salary, and commission of all employees who earn commissions. Sort data in descending order of salary and commissions. Use the column’s numeric position in the ORDER BY clause
SELECT LAST_NAME,SALARY,commission_pct
FROM employees
WHERE commission_pct IS NOT NULL
ORDER BY 2 DESC, 3 DESC;

--display the last name, salary, and commission for all employees whose commission is 20%.
SELECT LAST_NAME,SALARY,commission_pct
FROM employees
WHERE commission_pct=0.2;

--Display the employee number, last name, salary, and salary increased by 15.5% (expressed as a whole number) for each employee. Label the column New Salary.
--Hint: use the function ROUND (This function accepts two arguments. The first argument is the number with decimal, and 2nd argument is to specify the number of decimal positions to be rounded)
SELECT EMPLOYEE_ID,LAST_NAME,SALARY,ROUND(salary * 1.155, 0) AS "NEW SALARY"
FROM employees;

--displays the last name (with the first letter in uppercase and all the other letters in lowercase) and the length of the last name for all employees whose name starts with the letters “J,” “A,” or “M.” Give each column an appropriate label. Sort the results by the employees’ last names.
--Hint: Use the INITCAP function to display the names of the first character in upper case followed by the remaining letters in lower case
SELECT INITCAP(last_name) AS "Last Name", LENGTH(last_name) AS "Name Length"
FROM employees
WHERE last_name LIKE 'J%' OR last_name LIKE 'A%' OR last_name LIKE 'M%'
ORDER BY last_name;

--Display all employee details along with their department name. The output should contain every instance of entity type, employee, and department.
SELECT e.*, d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

--There are four coding/syntax errors in the following statement. Identify them.
--SELECT employee_id, last_name
--sal x 12 ANNUAL SALARY
--FROM employees;
SELECT employee_id, last_name, salary * 12 AS "ANNUAL SALARY"
FROM employees;

--I.	Write a query to display the system date. Label the column Date. (Hint: Use DUAL table)
SELECT SYSDATE AS "Date"
FROM DUAL;

--II.	Write a query to show Manager names along with employee names (Output must include employee who doesn't have managers as well)
SELECT e.first_name || ' ' || e.last_name as "Employee Name", m.first_name || ' ' || e.last_name as "Manager Name"
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;