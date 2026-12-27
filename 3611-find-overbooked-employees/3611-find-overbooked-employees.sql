SET DATEFIRST 1;

WITH WeeklyMeetings AS (
    SELECT
        employee_id,
        DATEPART(WEEK, meeting_date) AS week_num,
        YEAR(meeting_date) AS year_num,
        SUM(duration_hours) AS total_hours
    FROM meetings
    GROUP BY
        employee_id,
        YEAR(meeting_date),
        DATEPART(WEEK, meeting_date)
),
HeavyWeeks AS (
    SELECT
        employee_id,
        COUNT(*) AS meeting_heavy_weeks
    FROM WeeklyMeetings
    WHERE total_hours > 20
    GROUP BY employee_id
    HAVING COUNT(*) >= 2
)
SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    h.meeting_heavy_weeks
FROM employees e
JOIN HeavyWeeks h
    ON e.employee_id = h.employee_id
ORDER BY
    h.meeting_heavy_weeks DESC,
    e.employee_name ASC;