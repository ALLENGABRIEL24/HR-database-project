--select id, count(*) as occurrences
--from HR_Data_
--Group by id
--having count(*) >1;
--select
--id,
--first_name,
--last_name,
--Datediff(year,birthdate,getdate()) as
--age
--from HR_Data_;
--Employee retention
--select count(*) as activeemployees
--from HR_Data_
--Where termdate is null;
--Select count(*) as formeremployees
--from HR_Data_
--where termdate is not null;
Retention rate =
--select
--round((count(case when termdate is null then 1 end)* 100.00)
--/count(*),2
--) as rententionrate
--from HR_Data_
--select department,first_name,last_name
--from HR_Data_
--order by department, last_name;
--Select department, count(*) AS
--Totalemployees
--From HR_Data_
--Group BY department
--Order by Totalemployees Desc
--Emloyee Analysis
--Number of Emloyees by department
select department,
count(*) as TotalEmployees
From HR_Data_
Group By department
Order by Totalemployees Desc
--Employees by Gender
Select gender,
count(*) As total
from HR_Data_
Group by gender;
--Employees by Race
select race,
count(*) AS Total
From HR_Data_
Group By race
Order by Total Desc;
--Employees by State 
Select location_state,
count(*) as TotalEmployees
from HR_Data_
Group By location_state
Order By TotalEmployees Desc;
--Retention Analysis
--Active against Former employees
Select 
Count(case When termdate is Null
then 1 End) As ActiveEmployees,
Count(case When termdate is not null
Then 1 END) AS FormerEmployees
From HR_Data_
--Average length of Service
select
AVG(datediff(year,
hire_date,
isnull(termdate,Getdate()))) as
Averageyearsworked
From HR_Data_
--Hiring Trend
select
Year(hire_date) AS Hireyear,
count(*) As EmployeesHired
From HR_Data_
Group BY Year(hire_date)
Order BY HireYear;
--CTE
--Employees hired after 2015
with RecentEmployees As
(
Select *
From HR_Data_
Where Year(hire_date)>=2015)
Select department,
count(*) AS Employees
From RecentEmployees
--Window Function 
--Rank of Departments by Employee Count
select
department,
count(*) As TotalEmployees,
Rank() Over
(
Order By Count(*) Desc
) As DepartmentRank
From HR_Data_
Group BY department;
Group BY department;
--JOIN
Create Table DepartmentManagers
(
Department Varchar(100),
Manager Varchar(100)
);
Insert Into DepartmentManagers
Values
('sales','John Smith'),
('IT', 'Peter Huges'),
('HR' , 'Micheal Clerk');
Select 
h.first_name,
h.last_name,
h.department,
d.Manager
from HR_Data_ h
inner Join DepartmentManagers d
on h.department = d.Department;
