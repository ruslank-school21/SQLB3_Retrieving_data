WITH visit_date AS (
    SELECT generate_series('2022-01-01'::date, 
    '2022-01-10'::date, '1 day') AS missing_date)
SELECT date(gs.missing_date) AS missing_date
FROM visit_date as gs 
LEFT JOIN person_visits
ON missing_date = person_visits.visit_date AND (
    person_visits.person_id = 1 OR 
    person_visits.person_id = 2)
WHERE person_visits.id IS NULL 
ORDER BY missing_date;