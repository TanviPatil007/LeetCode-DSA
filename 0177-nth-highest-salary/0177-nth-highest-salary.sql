CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
   RETURN (
--       # Write your MySQL query statement below.
--        select distinct salary as "getNthHighestSalary"
--        from Employee
--        order by salary desc 
--        offset N-1 limit 1;
          select distinct salary 
from employee e1
where N=(select count(distinct salary)
        from employee e2
        where e2.salary >= e1.salary)
   );
 END




