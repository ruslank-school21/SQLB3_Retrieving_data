SELECT DISTINCT person.name
FROM person
JOIN person_order po1 ON person.id = po1.person_id
JOIN menu m1 ON m1.id = po1.menu_id AND m1.pizza_name LIKE 'pepperoni%'
JOIN person_order po2 ON person.id = po2.person_id
JOIN menu m2 ON m2.id = po2.menu_id AND m2.pizza_name LIKE 'cheese%'
WHERE gender = 'female'
ORDER BY person.name