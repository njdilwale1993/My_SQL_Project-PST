use pst_class1;

select* from employee;
select id,Name,City,sal,address,Mob_no,adhar_no,pan_no,department,count(*) from employee
group by id,Name,City,sal,address,Mob_no,adhar_no,pan_no,department having count(*) > 1 ;

select count(*) from employee
group by id,Name,City,sal,address,Mob_no,adhar_no,pan_no,department having count(*) > 1 ;

Select Name,City, count(*) from employee
Group by Name, City
Having count(*) > 1;


Select count(*) from employee
Group by Name, City
Having count(*) > 1 as duplicates;
 


select* from student;

select* , eng+math+sci/300*100 as total_marks from student;
select avg(eng) as total_avg from student;


select *  from student;

select*, (eng+Math+Sci) as total_marks , case
when (eng+Math+Sci) = 214 then 'A'
when (eng+Math+Sci) between 100 and 214 then 'B'
when (eng+Math+Sci) between 60 and 100 then 'C'
else 'fail'
end as grades from student;

select* from student   case 
when  gender ='Male' then 'M'
when  gender ='Female' then 'F'
end as gender;

select* from student 
order by gender  ,case 
when (select count(*) from student where gender= "M" >= 2
end from student;

select Name , sal ,case
when sal > 50000 then 'high'
else 'low'
end as category_ from employee;



select department, sal , case when sal > 60000 then'High permance'
else 'low parformance' 
end as performance from employee;

select *, if (department ='HR' and sal >=50000,'high','reguler') as catogery from employee;

