# Write your MySQL query statement below
select d1.name as "Department",e1.name as "Employee",
max(e1.salary) as "Salary"
from Employee e1 Inner Join Department d1
on e1.departmentId=d1.id
where salary>=(
    select max(salary) from Employee e2
    where e1.departmentId=e2.departmentId
    group By departmentId

)
group By d1.name,e1.name
; 