-- We start by exploring the dataset 
show tables;

-- Understanding each table 
desc employees; -- no null values, primary key emp_no
desc salaries; -- no null values, primary keys emp_no, from_date
desc departments; -- no null values, primary key dept_no, unique key dept_name
desc dept_emp; -- no null values, primary keys emp_no, dept_no
desc dept_manager; -- no null values, primary keys emp_no, dept_no
desc titles; -- null values are in to_date, primary keys emp_no, title, from_date

-- Understanding the size of the dataset overall
select count(*) from employees; -- 300024
select count(*) from salaries; -- 2844047
select count(*) from departments; -- 9
select count(*) from dept_emp; -- 331603
select count(*) from dept_emp; -- 331603
select count(*) from dept_manager; -- 24
select count(*) from titles; -- 443308

-- Checking if titles have null values 
Select * 
from titles
where to_date is null;

-- select statement selects all the records from the tables 
select * from employees;

-- select distinct statement is used to return only distinct unique values 
select distinct first_name, last_name from employees;

-- where clause is used to filter records, where clause is used to extract only those records that fulfill a specific condition
--  Find all employees who were hired after '1995-01-01'. Show their first_name, last_name and hire_date.
select first_name, last_name, hire_date
from employees
where hire_date > '1995-01-01';

-- Find all female employees who were born before '1960-01-01'. Show their first_name, last_name, gender and birth_date.
select first_name, last_name, gender, birth_date
from employees
where gender = 'F' AND birth_date < '1960-01-01';

-- order by keyword is used to sort the results in ascending or descending order. And default is ASC
select * from employees
order by birth_date desc;

-- check null values and not null 
select to_date
from titles
where to_date is null;

select * from employees
where first_name is not null;

-- select TOP, FETCH FIRST and LIMIT clause( mysql only supports limit clause, fetch first is used by oracle and top by sql server MS access
select * from employees
limit 5;

-- aggregate functions are used in group by clause of the select statement, the clause splits the result set in group of values
-- count function - How many employees are currently working in department 'd004'?
select count(*) from dept_emp
where dept_no = 'd004' and to_date = '9999-01-01';

-- sum function- What is the total salary bill of all current salaries in the company?
select sum(salary) from salaries
where to_date = '9999-01-01';

-- AVG function- What is the average salary of all current employees?
select avg(salary) from salaries
where to_date = '9999-01-01';

-- MAX function- What is the highest salary ever paid in the company?
select max(salary) from salaries;

-- MIN function- What is the earliest hire date in the company?
select min(hire_date) from employees;

-- Like operator is used in where clause to search for a specified pattern 
-- Find all employees whose first name starts with 'Mar'. Show their first_name, last_name and hire_date.
select first_name, last_name, hire_date
from employees
where first_name LIKE 'Mar%';

-- IN operator is used in where clause to check if a specified column value matches any value within a provided list.
-- IN is used for multiple OR it gives us cleaner and readable script
--  Find all employees who work in department 'd001', 'd002' or 'd003'. Show their emp_no and dept_no
select emp_no, dept_no
from dept_emp
where dept_no IN ('d001','d002','d003');

-- Between operator is used in where clause to select values in specified range and those values are inclusive of the range
-- Find all employees who were hired between '1990-01-01' and '1995-12-31'. Show their first_name, last_name and hire_date
select first_name, last_name, hire_date
from employees 
where hire_date between '1990-01-01' and '1995-12-31' ;

-- Group by clause-  Every column in SELECT that is NOT an aggregate function MUST appear in GROUP BY
-- Find the number of employees in each department. Show dept_no and the count.
select * from dept_emp;
select dept_no, count(*) -- count(emp_no) only counts non null values, count(*) counts all values 
from dept_emp 
group by dept_no;

--  Find the average salary per emp_no from the salaries table where to_date = '9999-01-01'
select emp_no, avg(salary) from salaries
where to_date = '9999-01-01'
group by emp_no;

-- Where clause is used to filter rows before grouping
-- Having clause is used to filter groups after grouping
-- Find departments that have more than 20000 current employees. Show dept_no and count.
select dept_no, count(*) 
from dept_emp
group by dept_no
having count(*) > 20000;

--  Find departments where the average current salary is greater than 60000. Show dept_no and average salary.
select emp_no, avg(salary) 
from salaries
where to_date = '9999-01-01'
group by emp_no
having avg(salary) > 60000;

-- Find all employees and sort them by hire_date from newest to oldest. Show first_name, last_name and hire_date.
select first_name, last_name, hire_date
from employees
order by hire_date desc;

-- Find the top 5 highest current salaries in the company. Show emp_no and salary.
select emp_no, salary
from salaries 
where to_date = '9999-01-01'
order by salary desc
limit 5;

-- INNER JOIN - shows the results only that matches from both the tables excludes those values that don't have a match
-- Show the first_name, last_name of each employee and the dept_no they belong to.
select first_name, last_name, dept_no
from employees e
Join dept_emp d on e.emp_no = d.emp_no;

-- Show first_name, last_name and their department name dept_name.
select e.first_name, e.last_name, d.dept_name
from employees e
join dept_emp de on e.emp_no = de.emp_no
join departments d on de.dept_no = d.dept_no;

-- Show first_name, last_name and their current salary
select e.first_name, e.last_name, s.salary, s.to_date
from employees e
join salaries s on e.emp_no = s.emp_no
where s.to_date = '9999-01-01';

-- Show first_name, last_name, dept_name and current salary for each employee.
select e.first_name, e.last_name, d.dept_name, s.salary, s.to_date
from employees e
join dept_emp de on e.emp_no = de.emp_no
join departments d on d.dept_no = d.dept_no
join salaries s on e.emp_no = s.emp_no
where s.to_date = '9999-01-01';

-- Show first_name, last_name and their current title.
select e.first_name, e.last_name, t.title
from employees e
join titles t on e.emp_no = t.emp_no
where t.to_date = '9999-01-01';

-- LEFT JOIN - All rows from the left table + matches from the right, if there is not match it returns NULL for the right table
-- Show all employees and their department number, including employees who are not assigned to any department. Show first_name, last_name and dept_no.
select e.first_name, e.last_name, de.dept_no
from employees e
left join dept_emp de on e.emp_no = de.emp_no;

-- Find all employees who are not assigned to any department. Show first_name and last_name.
select e.first_name, e.last_name
from employees e
left join dept_emp de on e.emp_np = de.emp_no
where dept_no is not null;

-- Show all departments and the number of employees in each, including departments with no employees. Show dept_name and employee count.
select d.dept_name, count(de.emp_no) as employee_count
from departments d
left join dept_emp de on d.dept_no = de.dept_no
group by d.dept_name;

-- Show all employees and their current salary, including employees who have no salary record. Show first_name, last_name and salary.
select e.first_name, e.last_name, s.salary
from employees e
left join salaries s on e.emp_no = s.emp_no
where s.to_date = '9999-01-01';

-- Show all employees and their current title, including employees who have no title record. Show first_name, last_name and title.
select e.first_name, e.last_name, t.title
from employees e
left join titles t on e.emp_no = t.emp_no
and t.to_date = '9999-01-01';

-- Find all departments that have no employees assigned to them. Show dept_name.
select d.dept_name 
from departments d
left join dept_emp de on d.dept_no = de.dept_no
where emp_no is null;

-- Show all employees and their current salary and department name. Include employees with no salary or department record. Show first_name, last_name, dept_name and salary
select e.first_name, e.last_name, d.dept_name, s.salary
from employees e
left join salaries s on e.emp_no = s.emp_no
and s.to_date = '9999-01-01'
left join dept_emp de on e.emp_no = de.emp_no
and de.to_date = '9999-01-01'
left join departments d on de.dept_no = d.dept_no;




