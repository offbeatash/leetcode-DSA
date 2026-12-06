/* Write your T-SQL query statement below */
with Hierarchy as
(
    select
        employee_id,
        employee_name,
        manager_id,
        salary,
        1 as level
    from Employees
    where manager_id is null

    union all

    select 
        e.employee_id, 
        e.employee_name,
        e.manager_id,
        e.salary,
        h.level + 1
    from Employees e
    inner join Hierarchy h
        on e.manager_id = h.employee_id
),
Reports as
(
    select 
        employee_id as manager_id,
        employee_id as subordinate_id
    from Employees

    union all

    select 
        r.manager_id,
        e.employee_id
    from Reports r
    inner join Employees e
        on e.manager_id = r.subordinate_id
)

select
    h.employee_id,
    h.employee_name,
    h.level,
    count(r.subordinate_id) -1 as team_size,
    sum(e.salary) as budget
from Hierarchy h
inner join Reports r
    on h.employee_id = r.manager_id
inner join Employees e
    on r.subordinate_id = e.employee_id
group by h.employee_id, h.employee_name, h.level
order by h.level asc, budget desc, h.employee_name asc
option (maxrecursion 0);