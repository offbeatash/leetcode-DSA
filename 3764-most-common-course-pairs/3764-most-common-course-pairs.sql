/* Write your T-SQL query statement below */
with Topper as(
    select user_id
    from course_completions
    group by user_id
    having count(*) >= 5
        and avg(cast(course_rating as float)) >=4
),

CoursePair as(
    select 
        course_name as first_course,
        LEAD(course_name) over(
            partition by user_id
            order by completion_date
        ) as second_course
    
    from course_completions
    where user_id in(
        select user_id
        from Topper
    )
)
select 
    first_course,
    second_course,
    count(*) as transition_count
from CoursePair
where second_course is not null
group by first_course, second_course
order by
    transition_count desc,
    first_course asc,
    second_course asc