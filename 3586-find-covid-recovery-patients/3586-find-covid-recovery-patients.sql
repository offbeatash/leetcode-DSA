/* Write your T-SQL query statement below */
Select 
    p.patient_id,
    p.patient_name,
    p.age,
    datediff(day, min(a.test_date), min(b.test_date)) as recovery_time
from patients p
join covid_tests a
    on p.patient_id = a.patient_id
join covid_tests b
    on b.patient_id = a.patient_id
where a.result = 'Positive'
    and b.result = 'Negative'
    and b.test_date > a.test_date
group by p.patient_id, p.patient_name, p.age
order by recovery_time asc, p.patient_name asc;