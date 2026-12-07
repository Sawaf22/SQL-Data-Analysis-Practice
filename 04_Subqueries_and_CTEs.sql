use subCTE;

---- SubQuery
--- 1
select c.company_name , avg(i.price) as AVGPrice
from items i join company c 
on i.company_id = c.company_id
group by c.company_name;

--- 2
select c.company_name , avg(i.price) as AVGPrice
from items i join company c 
on i.company_id = c.company_id
group by c.company_name
having avg(i.price) > (select avg(price) from items);

--- 3
select e.emp_id, e.emp_fname, e.emp_lname,  d.dept_code
from employees e join departments d
on e.emp_dept = d.dept_code
where d.dept_budget > (select avg(dept_budget) from departments);

--- 4 

with ed_counts as (
	select emp_dept , count(emp_id) as emp_count from employees
	group by emp_dept
)
select  d.dept_code , d.dept_name 
from departments d join employees e
ON d.dept_code = e.emp_dept
group by d.dept_code , d.dept_name
having count(e.emp_id) > 
	(select avg(emp_count * 1.0) from ed_counts);

--- 5
select item_id, item_name, price,  company_id from items i1
where price < 
	(select avg(price) from items i2 where i1.company_id = i2.company_id);

---- CTE

--- 1
with avgItPrice as (
	select avg(price) as AVGPrice from items
)

select item_id , price from items 
where price > 
	(select AVGPrice from avgItPrice);

select item_id , price from items 
where price > 
	(select AVG(price) from items);

--- 2
with countItComp as(
	select c.company_name , count(i.item_id) as itemsCountPerComp
	from items i join company c
	on i.company_id = c.company_id
	group by c.company_name
)
select company_name , itemsCountPerComp from countItComp;

--- 3
with AVGPriceComp as (
	select c.company_id ,c.company_name , avg(i.price) as AVGPricePerComp 
	from items i join company c 
	on i.company_id = c.company_id
	group by c.company_id , c.company_name
)
select company_id , company_name ,AVGPricePerComp from AVGPriceComp
where AVGPricePerComp > 2000;

--- 4
with EmpDepNames as(
	select concat(e.emp_fname , ' ' , e.emp_lname ) as fullName, d.dept_name 
	from employees e  join departments d 
	on e.emp_dept = d.dept_code
)
select fullName , dept_name from EmpDepNames;

--- 5
with AVGBudget as (
	select avg(dept_budget) as  avgBud from departments
)
select dept_code , dept_name , dept_budget from departments 
where dept_budget > 
	(select avgBud from avgBudget);