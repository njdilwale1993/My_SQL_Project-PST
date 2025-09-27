use pst_class1;
select* from student_table;

alter table student_table
add column Gender int;

update student_table
set Gender ='M'
where stud_id =101;

----Q73 Display student details along with total_marks of the student---

select eng+Math+Sci from student_table;


---- Q74  Q73 + we have to provide grades on the basis of their total marks and condition_is---

select  eng+Math+Sci as total_marks , case
when eng+Math+Sci >= 150 then 'A'
when eng+Math+Sci >= 100 and eng+Math+Sci < 150 then 'B'
when eng+Math+Sci >= 60 and eng+Math+Sci < 100 then 'C'
else fail
end from student_table;

select* from student_table;

---- Q75 replace M to Male and F to female---
select  Gender as total_marks , 
set gender = case
when M >= M then 'Male'
when F >= F then 'Female'
else fail
end from student_table;
---2 method---

select  Gender as tot, case
when Gender >= M then 'Male'
else Female
end from student_table;

select * from student;
--- Q 76 change M with male and F with female permanantly in student table---?
select Gender 

---- we have to sort student on gender when no of male students are more than 5 , if not than sort on student name_?
Select * from student order by 
case when (select count(*) from student where gender ='Female') >3 then gender
else std_name end;


--- Q77 FO emp details and categorised salary as high and low based on salary if it is greater than 50k?--

select* , if (dept ='IT' and sal >= 50000, 'High','Low') as sal cat from employee; 


--- Q79 FO emp details 
and if dept is IT and their salary greater than 50000 then he is eligible for bonus otherwie 'not Eligible'?

select *, if (dept ='IT' and sal >= 50000,(IT <50000, 'eligible','not eligible') as bonus from employee;

Q 80 check if emp is from HR dept and salary is greater than 60k  or  they belong from pune city will be a high performance else reguler performance ?---
 select *,if 
 
 select *, if (dept ='HR' and sal > 60000 and city = 'Mumbai','High performance','Reguler permance') as performance from employee2;


---- Q 81 FO highest salary from em table----

select sal from employee2
order by sal desc limit 1; 
-----or-------
select max(sal) from employee2;


----Q 82  FO emp name who is tacking highest salary----

select em_name, sal from employee2
order by sal desc limit 1;

----or --- subqurry------ outer qurrry--- inner querry----

select em_name,sal from employee2
where sal=(select max(sal) from employee2);

 select *from employee2;
---- Q 83  FO 2nd highest salary from emp table using sub qurry ?--

select max(sal) from employee2
where sal < (select max(sal) from employee2); 


----Q 84  FO  em name who is taking 2 nd highest salary---

select em_name from employee2
where sal = (select max(sal) from employee2
where sal < (select max(sal) from employee2)); 

----Q 85   FO 3rd highest salary from emp table sub query_---


select* from employee2;

----Q86 FO emp anme who is taking 3 rd highest salary ----

select em_name , sal from employee2
where sal = (select max(sal) from employee2
where sal < (select max(sal) from employee2
where sal < (select max(sal) from employee2))); 


------Q 87 Create below table_-----

alter table employee2
drop column dept ;


-------Q 88 emp namwe who is working in IT department ---  

select em_name from employee2
where id in (Select id from dept where Dname= 'IT');


---Q 89 FO all department names where employee belongs from pune city ?

select Dname from dept
where id IN(Select id from employee2 where city = 'Pune');


----Q 90  identify those asssocited with HR department determine the employee name__?

select em_name from employee2
where id in (Select id from dept where Dname = 'HR');




select*from employee2;
select * from dept;


create table dept (Did varchar(20),Dname char(20),eid int);

select*from employee2;
select*from dept;

insert into dept value ('D1','IT',101),('D2','HR',102),('D3','HR',103);

alter table dept
rename column eid to id;


Q 91 find out employee names working in department ----

select em_name from employee2
where id in (select id from dept);

select em_name from employee2
where id is not null;

Q 92 find out each employee working in department---

select em_name from employee2
where id in (select id from dept);


Q 93  find out each department where employee are working__---
 select Dname from dept
 where id in (select id from employee2);


Q 94 find out ename of employees who worked from pune city---  duplicate

select distinct em_name from employee2
where id in (select id  from dept) and city ='Pune';

Q 95 find out department names of the employee who worked from pune city 

select Dname from dept
where id in (select id from employee2 where city = 'Pune');

Q 96 find out out department names of employee whose salary is in 10k to 25k ---

select Dname from dept 
where id in ( select id from employee2 where sal between 10000 and 25000);

Q 97 find deparrment name of employee who belong to mumbai city and salary is between 10 kto 25 k---

select Dname from dept
where id in (select id from employee2 where city ='Mumbai' and sal between 9000 and 15000);


Q 98 find out employee names who belong to HR and IT department ----

select em_name from employee2
where id in (select id from dept where Dname in ('HR','IT'));

select* from employee2;
select* from dept;


alter table student_table
modify column Gender char(20);
 
--- last_ day_-----
Join_ cross_ product_ + some Condition_ ---



Q  FO em_name and dname from both table____

select em_name, dname from employee2  inner join dept 
on employee2.id = dept.id;

insert into dept (Did,Dname) 
 value ('D4','Mkt');

select* from employee2;
select* from dept;

Q FO each emp working in each department _

select em_name,Dname from employee2 left join dept
on employee2.id = dept.id;
     ---or----
select em_name,Dname from dept right join employee2
on employee2.id = dept.id;


select employee2. *, Dname from employee2 left join dept
on employee2.id = dept.id;

select employee2. *, Dname from employee2 full join dept
on employee2.id = dept.id;


---- Q94 FO first name ,Lastname and address of each staff members ----

   _   
select s.first_name,s.last_name,a.Address  from staff s left join address a
on s.address_id = a.Address;

 
 use sakila;
show tables;
select* from address;
select* from staff;
select* from city;
select* from payment;

select

Q 95 FO first_name ,last_name ,Adress and city name of each staff members ?

select s.first_name,s.last_name,a.address,c.city  from staff s left join address a
on s.address_id = a.address_id
inner join city c
on a.city_id = c.city_id;


Q FO 96  FO first_name ,last_name ,Adress and city , country name of each staff members ?

select s.first_name,s.last_name,a.address,c.city  from staff s left join address a
on s.address_id = a.address_id
inner join city c
on a.city_id = c.city_id
inner join country co
on co.country_id = co.country_id;


Q 97  FO total amount by each staff membar in august 2005?

select s.first_name,s.last_name, sum(amount) as total_amount from staff s 
inner join  payment p
on s.staff_id = p.staff_id 
where p.payment_date between '2005-08-01' and '2005-08-31'
group by s.first_name, s.last_name;

Q 98  FO how many copies of hunchback impossible exist in inventory system_ ?---

select COUNT(*) as number_of_copies from inventory i
Inner join film f on i.film_id = f.film_id
where f.title = 'Hunchback Impossible';


select* from staff;
select* from category;
select* from payment;
select* from inventory;
select* from film;
select* from rental;
select* from customer;
select* from category;
select *from film  where title = 'sci-fi';

Q 99  FO film name which is getting highest revenue for video renting organization_ ?---


select f.title, sum(amount) as total_revenu from film f
inner join rental r on f.film_id = r.staff_id
inner join payment p on r.rental_id = p.rental_id
group by f.title
order by total_revenu desc limit 1;

Q FO Full name of the customer who have rented sci-fi movies more than  ?--

select C.first_name, C.last_name from customer C
inner join rental R on C.customer_id= R.customer_id
inner join film F on F.film_id = R.film_id
inner join category CAT on CAT.category_id = R.category.id
where CAT.category_name = 'Sci-Fi'
group by c.full_name having count(r.rental_id) > 2;

select distinct concat(first_name, ' ', last_name) as Customer_name
from customer c
inner join rental r on r.customer_id = c.customer_id
inner join inventory i on i.inventory_id = r.inventory_id
inner join film f on f.film_id = i.film_id
inner join film_category fc on fc.film_id = f.film_id
inner join category ca on ca.category_id = fc.category_id
where name = 'sci-fi' and rental_id > 2;

select* from category order by name = 'c_%';