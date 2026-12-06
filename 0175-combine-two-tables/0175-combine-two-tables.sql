# Write your MySQL query statement below
select firstName,lastName, city,state from Person p left Outer Join Address a
on p.personId=a.personId;