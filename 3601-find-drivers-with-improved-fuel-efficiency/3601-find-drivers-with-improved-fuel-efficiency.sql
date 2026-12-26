/* Write your T-SQL query statement below */
select
    d.driver_id,
    d.driver_name,
    ROUND(avg(case when MONTH(t.trip_date) <=6 
        then 1.0 * t.distance_km/t.fuel_consumed end), 2) as first_half_avg,
    round(avg(case when MONTH(t.trip_date) > 6 
        then 1.0 * t.distance_km/t.fuel_consumed end), 2) as second_half_avg,
    ROUND(AVG(CASE WHEN MONTH(t.trip_date) > 6 THEN 1.0 * t.distance_km / t.fuel_consumed END)
        - AVG(CASE WHEN MONTH(t.trip_date) <= 6 THEN 1.0 * t.distance_km / t.fuel_consumed END),2) 
            AS efficiency_improvement

from drivers d
join trips t
    on t.driver_id = d.driver_id
group by d.driver_id, d.driver_name

having
    avg(case when month(t.trip_date) <=6 then 1.0*t.distance_km/t.fuel_consumed end) <
    avg(case when month(t.trip_date) >6 then 1.0*t.distance_km/t.fuel_consumed end)
    
Order by efficiency_improvement desc, driver_name asc