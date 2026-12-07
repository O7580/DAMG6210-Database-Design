--List name and salary of employees whose salary is more than 1000
select ename, sal from emp where sal > 1000;

--List names of CLERK’s working in department 20
select ename from emp where job = 'CLERK' and deptno = 20;

--List employee names of job type analysts, salesmen
select ename from emp where job IN('ANALYST','SALESMAN');

--List names of employees who are not managers
select ename from emp where job != 'MANAGER';

--List name of employees whose employee numbers are 7369, 7521, 7934, 7788
select ename from emp where empno IN(7369,7521,7934,7788);

--List employee names who doesn’t belong to department 20, 30
select ename from emp where deptno NOT IN(20,30);

--List employee name and salary whose salary is between 1000 and 2000
select ename from emp where sal between 1000 and 2000;

--List different jobs available in EMP table
select job from emp;

--List department names and locations from DEPT table
select dname,loc from dept;

--List employee names who have joined during the period of 30th June 1981 and 31st December 1981
select ename from emp where hiredate between to_date ('30-june-1981') and to_date('31-dec-1981');

--List employees whose names start with capital "S"
select ename from emp where ename like 'S%';

--List names of employee having "I" as second character
select ename from emp where ename like '_I%';

--List name, sal and Calculate 10% bonus amount based on their salary for each employee
select ename , sal , sal * 0.10 as bonus_amt from emp;

--Using catalog tables, generate an output which displays tablename, column name, datatype and its width of all the tables that are available under the user that you logged in. (Expected to see the details of tables EMP, DEPT and SALGRADE)
select table_name,column_name,data_type,data_length from user_tab_columns where table_name IN('EMP','DEPT','SALGRADE') order by table_name, column_id;

--list details from table emp where ename ends with 'H' and contains 5 characters.
select * from emp where ename like '____H%';

--List details of the employee's who joined on 3rd December, 1981.
select * from emp where hiredate = to_date('3-december-1981');

--Write an SQL statement to print current database server date and time along with logged in username (Hint: use USER for oracle and CURRENT_USER for SQL Server / sysdate for oracle and getdate() for SQL Server)
select sysdate as currentdate, user as loggeduser from dual;

--List all employee names which has a character '_' (Underscore)
select ename from emp where ename like '%\_%';

--List employee names who belongs to department 20 and  30 with salary greater than 1500 
select ename from emp where deptno IN(20,30) AND sal>1500;

--List all department names and locations. (Available in table DEPT)
select dname , loc from dept;