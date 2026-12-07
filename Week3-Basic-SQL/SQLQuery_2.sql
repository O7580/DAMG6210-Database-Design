--1.	List name and salary of employees whose salary is more than 1000
SELECT ename, sal 
FROM emp 
WHERE sal > 1000;

--2.	List names of CLERK’s working in department 20
SELECT ename 
FROM emp 
WHERE job = 'CLERK' AND deptno = 20;

--3.	List employee names of job type analysts, salesmen
SELECT ename 
FROM emp 
WHERE job IN ('ANALYST', 'SALESMAN');

--4.	List names of employees who are not managers
SELECT ename 
FROM emp 
WHERE job <> 'MANAGER';

--5.	List name of employees whose employee numbers are 7369, 7521, 7934, 7788
SELECT ename 
FROM emp 
WHERE empno IN (7369, 7521, 7934, 7788);

--6.	List employee names who don’t belong to department 20, 30
SELECT ename 
FROM emp 
WHERE deptno NOT IN (20, 30);

--7.	List employee name and salary whose salary is between 1000 and 2000
SELECT ename, sal 
FROM emp 
WHERE sal BETWEEN 1000 AND 2000;

--8.	List different jobs available in EMP table
SELECT DISTINCT job 
FROM emp;

--9.	List department names and locations from DEPT table
SELECT dname, loc 
FROM dept;

--10.	List employee names who have joined during the period of 30th June 1981 and 31st December 1981
SELECT ename 
FROM emp 
WHERE hiredate BETWEEN '1981-06-30' AND '1981-12-31';

--11.	List employees whose names start with capital "S"
SELECT ename 
FROM emp 
WHERE ename LIKE 'S%';

--12.	List names of employee having "I" as second character
SELECT ename 
FROM emp 
WHERE ename LIKE '_I%';

--13.	List name, sal and Calculate 10% bonus amount based on their salary for each employee
SELECT ename, sal, sal * 0.1 AS bonus 
FROM emp;

--14.	Using catalog tables, generate an output which displays tablename, column name, datatype and its width of all the tables that are available under the user that you logged in. (Expected to see the details of tables EMP, DEPT and SALGRADE)
SELECT 
    TABLE_NAME, 
    COLUMN_NAME, 
    DATA_TYPE, 
    CHARACTER_MAXIMUM_LENGTH 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME IN ('EMP', 'DEPT', 'SALGRADE');

--15.	list details from table emp where ename ends with 'H' and contains 5 characters.
SELECT * 
FROM emp 
WHERE ename LIKE '____H';

--16.	List details of the employees who joined on 3rd December 1981.
SELECT * 
FROM emp 
WHERE hiredate = '1981-12-03';


--17.	Write an SQL statement to print current database server date and time along with logged in username (Hint: use USER for oracle and CURRENT_USER for SQL Server / sysdate for oracle and getdate() for SQL Server)
SELECT GETDATE() AS ServerDateTime, CURRENT_USER AS LoggedInUser;


--18.	List all employee names which has a character '_' (Underscore)
SELECT ename 
FROM emp 
WHERE ename LIKE '%\_%' ESCAPE '\';


--19.	List employee names who belongs to department 20 and 30 with salary greater than 1500 
SELECT ename 
FROM emp 
WHERE deptno IN (20, 30) AND sal > 1500;


--20.	List all department names and locations. (Available in table DEPT)
SELECT dname, loc 
FROM dept;












 
