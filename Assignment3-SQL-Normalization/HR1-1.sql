--1.The HR department wants to find the duration of employment for each employee. So, display the last name and calculate the number of months between today and the date on which the employee was hired. Label the column MONTHS_WORKED. Order your results by the number of months employed. Round the number of months up to the closest whole number
SELECT last_name, ROUND(MONTHS_BETWEEN (SYSDATE,hire_date)) AS MONTHS_WORKED
FROM employees
ORDER BY MONTHS_WORKED;

--2. Display the last name and salary for all employees. Format the salary to be 15 characters long, left-padded with the $ symbol. Label the column SALARY.
SELECT LAST_NAME,
LPAD('$' || TO_CHAR(SALARY), 15, '$') AS SALARY
FROM EMPLOYEES;

--3. Displays the first eight characters of the employees’ last names and indicates the amounts of their salaries with asterisks. Each asterisk signifies a thousand dollars. Sort the data in descending order of salary. Label the column EMPLOYEES_AND_THEIR_SALARIES
SELECT SUBSTR(LAST_NAME, 1, 8) || ' ' || RPAD('*',FLOOR(SALARY/1000), '*') AS EMPLOYEES_AND_THEIR_SALARIES
FROM EMPLOYEES
ORDER BY SALARY DESC;

--4. Create a query to display the last name and the number of weeks employed for all employees in department 90. Label the number of weeks column TENURE. Truncate the number of weeks value to 0 decimal places. Show the records in descending order of the employee’s tenure. (Since TENURE is calculated based on current system date this value will differ every time you run the query on each different day(s))
SELECT LAST_NAME,
TRUNC(MONTHS_BETWEEN(SYSDATE, HIRE_DATE) * 4.34524) AS TENURE
FROM EMPLOYEES
WHERE DEPARTMENT_ID = 90
ORDER BY
TENURE DESC;

--5. Create a report that produces the following for each employee: <employee last name> earns <salary> monthly but wants <3 times salary.>. Label the column Dream Salaries.
SELECT last_name || ' earns ' || salary || ' monthly but wants ' || (salary * 3) || '.' AS "Dream Salaries"
FROM Employees;

--6. Display each employee’s last name, hire date, and salary review date, which is the first Monday after six months of service. Label the column REVIEW. Format the dates to appear in the format similar to “Monday, the Thirty-First of July, 2000.” (Hint: Use function NEXT_DAY function and ADD_MONTHS functions to answer this question)
SELECT 
    last_name, 
    TO_CHAR(hire_date, 'FMDay,') || ' the ' ||
    CASE 
        WHEN TO_CHAR(hire_date, 'DD') = '01' THEN 'First' 
        WHEN TO_CHAR(hire_date, 'DD') = '02' THEN 'Second' 
        WHEN TO_CHAR(hire_date, 'DD') = '03' THEN 'Third' 
        WHEN TO_CHAR(hire_date, 'DD') = '04' THEN 'Fourth' 
        WHEN TO_CHAR(hire_date, 'DD') = '05' THEN 'Fifth' 
        WHEN TO_CHAR(hire_date, 'DD') = '06' THEN 'Sixth' 
        WHEN TO_CHAR(hire_date, 'DD') = '07' THEN 'Seventh' 
        WHEN TO_CHAR(hire_date, 'DD') = '08' THEN 'Eighth' 
        WHEN TO_CHAR(hire_date, 'DD') = '09' THEN 'Ninth' 
        WHEN TO_CHAR(hire_date, 'DD') = '10' THEN 'Tenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '11' THEN 'Eleventh' 
        WHEN TO_CHAR(hire_date, 'DD') = '12' THEN 'Twelfth' 
        WHEN TO_CHAR(hire_date, 'DD') = '13' THEN 'Thirteenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '14' THEN 'Fourteenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '15' THEN 'Fifteenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '16' THEN 'Sixteenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '17' THEN 'Seventeenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '18' THEN 'Eighteenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '19' THEN 'Nineteenth' 
        WHEN TO_CHAR(hire_date, 'DD') = '20' THEN 'Twentieth' 
        WHEN TO_CHAR(hire_date, 'DD') = '21' THEN 'Twenty-First' 
        WHEN TO_CHAR(hire_date, 'DD') = '22' THEN 'Twenty-Second' 
        WHEN TO_CHAR(hire_date, 'DD') = '23' THEN 'Twenty-Third' 
        WHEN TO_CHAR(hire_date, 'DD') = '24' THEN 'Twenty-Fourth' 
        WHEN TO_CHAR(hire_date, 'DD') = '25' THEN 'Twenty-Fifth' 
        WHEN TO_CHAR(hire_date, 'DD') = '26' THEN 'Twenty-Sixth' 
        WHEN TO_CHAR(hire_date, 'DD') = '27' THEN 'Twenty-Seventh' 
        WHEN TO_CHAR(hire_date, 'DD') = '28' THEN 'Twenty-Eighth' 
        WHEN TO_CHAR(hire_date, 'DD') = '29' THEN 'Twenty-Ninth' 
        WHEN TO_CHAR(hire_date, 'DD') = '30' THEN 'Thirtieth' 
        WHEN TO_CHAR(hire_date, 'DD') = '31' THEN 'Thirty-First' 
    END || ' of ' || TO_CHAR(hire_date, 'FMMonth, FMYYYY.') AS "Hire Date",
    TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'FMDay, "the" ') ||
    CASE 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '01' THEN 'First' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '02' THEN 'Second' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '03' THEN 'Third' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '04' THEN 'Fourth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '05' THEN 'Fifth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '06' THEN 'Sixth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '07' THEN 'Seventh' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '08' THEN 'Eighth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '09' THEN 'Ninth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '10' THEN 'Tenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '11' THEN 'Eleventh' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '12' THEN 'Twelfth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '13' THEN 'Thirteenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '14' THEN 'Fourteenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '15' THEN 'Fifteenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '16' THEN 'Sixteenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '17' THEN 'Seventeenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '18' THEN 'Eighteenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '19' THEN 'Nineteenth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '20' THEN 'Twentieth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '21' THEN 'Twenty-First' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '22' THEN 'Twenty-Second' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '23' THEN 'Twenty-Third' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '24' THEN 'Twenty-Fourth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '25' THEN 'Twenty-Fifth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '26' THEN 'Twenty-Sixth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '27' THEN 'Twenty-Seventh' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '28' THEN 'Twenty-Eighth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '29' THEN 'Twenty-Ninth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '30' THEN 'Thirtieth' 
        WHEN TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'DD') = '31' THEN 'Thirty-First' 
    END || ' of ' || TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY'), 'FMMonth, FMYYYY.') AS "Review"
FROM employees;

--7. Display the last name, hire date, and day of the week on which the employee started. Label the column DAY. Order the results by the day of the week, starting with Monday. (Hint: you can apply functions in order by clause. Eg. ORDER BY TO_CHAR(Hire_Date) )
SELECT last_name, hire_date, TO_CHAR(hire_date, 'Day') AS DAY
FROM employees
ORDER BY
CASE
WHEN TO_CHAR(hire_date, 'D') = '1' THEN 7 --SUNDAY
WHEN TO_CHAR(hire_date, 'D') = '2' THEN 1 --MONDAY
WHEN TO_CHAR(hire_date, 'D') = '3' THEN 2 --TUESDAY
WHEN TO_CHAR(hire_date, 'D') = '4' THEN 3 --WEDNESDAY
WHEN TO_CHAR(hire_date, 'D') = '5' THEN 4 --THRUSDAY
WHEN TO_CHAR(hire_date, 'D') = '6' THEN 5 --FRIDAY
WHEN TO_CHAR(hire_date, 'D') = '7' THEN 6 --SATURDAY
END;

--8. Find the highest, lowest, sum, and average salary of all employees. Label the columns Maximum, Minimum, Sum, and Average, respectively. Round your results to the nearest whole number.
SELECT ROUND(MAX(SALARY)) AS Maximum, ROUND(MIN(SALARY)) AS Minimum,ROUND(SUM(SALARY)) AS Sum,ROUND(AVG(SALARY)) AS Average
FROM EMPLOYEES;

--9. Display the number of people with the same job.
SELECT job_id,COUNT(*) AS number_of_people
from employees
group by job_id;

--10. Using MANAGER_ID column determine number of managers in employee's table and label the column as "Number Of Managers" (hint: Unique list)
SELECT COUNT(DISTINCT(manager_id)) AS UNIQUE_MANAGERS
from employees;

--11. Find the difference between the highest and lowest salaries. Label the column DIFFERENCE.
SELECT (MAX(SALARY)-MIN(SALARY)) AS DIFFERENCE
FROM employees;

--12. Create a report to display the manager number and the salary of the lowest-paid employee for that manager. Exclude anyone whose manager is not known
SELECT manager_id,MIN(salary) AS LOWEST_SALARY
from employees
where manager_id IS NOT NULL
GROUP BY manager_id;

--13. Write a query for the HR department to produce the addresses of all the departments. Use the LOCATIONS and COUNTRIES tables. Show the location ID, street address, city, state or province, and country in the output. Use a NATURAL JOIN to produce the results
SELECT location_id, street_address, city, state_province, country_name
FROM locations NATURAL JOIN countries;

--14. HR department needs a report of employees in Toronto. Display the last name, job, department number, and department name for all employees who work in Toronto
SELECT e.last_name, e.job_id, e.department_id, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
WHERE l.city = 'Toronto';

--15.The HR department wants to determine the names of all employees who were hired after Davies. Create a query to display the name and hire date of any employee hired after employee Davies
SELECT last_name, hire_date
FROM employees
WHERE hire_date > (SELECT hire_date FROM employees WHERE last_name = 'Davies');
