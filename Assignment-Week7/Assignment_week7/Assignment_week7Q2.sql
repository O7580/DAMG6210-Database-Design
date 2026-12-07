--Find the top two least paid employees in each department, along with their department name, employee name, salary, job title
SELECT dept_name, ename, job, sal
FROM (
    SELECT 
        d.dname AS dept_name,
        e.ename,
        e.job,
        e.sal,
        RANK() OVER (PARTITION BY e.deptno ORDER BY e.sal ASC) AS rnk
    FROM emp e
    JOIN dept d ON e.deptno = d.deptno
)
WHERE rnk <= 2
ORDER BY dept_name, rnk;


--List employees who have a salary greater than the average salary of all employees.
SELECT * 
FROM emp
WHERE sal > (SELECT AVG(sal) FROM emp);

--List employees who were hired in the same month and year as the employee SCOTT
SELECT empno, ename, job, hiredate, deptno, sal
FROM emp
WHERE TO_CHAR(hiredate, 'MM-YYYY') = 
      (SELECT TO_CHAR(hiredate, 'MM-YYYY') 
       FROM emp 
       WHERE ename = 'SCOTT')
AND ename <> 'SCOTT'; 

--List employee details with a salary greater than the average salary in their department.
SELECT emp.*
FROM emp
JOIN (
    SELECT deptno, AVG(sal) AS avg_sal
    FROM emp
    GROUP BY deptno
) dept_avg ON emp.deptno = dept_avg.deptno
WHERE emp.sal > dept_avg.avg_sal;

--Which departments have the maximum and least number of employees 
WITH DepartmentEmployeeCount AS (
    SELECT d.deptno, d.dname, COUNT(e.empno) AS emp_count
    FROM dept d
    LEFT JOIN emp e ON d.deptno = e.deptno
    GROUP BY d.deptno, d.dname
),
MaxMinDept AS (
    SELECT 
        deptno, 
        dname, 
        emp_count, 
        RANK() OVER (ORDER BY emp_count DESC) AS max_rank,
        RANK() OVER (ORDER BY emp_count ASC) AS min_rank
    FROM DepartmentEmployeeCount
)
SELECT deptno, dname, emp_count, 
       CASE 
           WHEN max_rank = 1 THEN 'Maximum Employees'
           WHEN min_rank = 1 THEN 'Minimum Employees'
       END AS category
FROM MaxMinDept
WHERE max_rank = 1 OR min_rank = 1;
