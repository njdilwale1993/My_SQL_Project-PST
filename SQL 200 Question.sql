use pst_class1;

--- Q 1  Display the details of all employees ?---
select* from employee;


---Q 2  Display the depart information from department table ?---
select department from employee;

---Q 3  Display the name and job for all the employees ?---

select Name,department from employee;

---Q 4  Display the name and salary for all the employees?---

select Name,sal from employee;

--- Q 5)	Display the employee no and total salary for all the employees ?---

select count(*),sum(sal) as total_Salary from employee ;

